//
//  ImageCache.swift
//  ImageLoaderDemo
//
//  Created by gagan joshi on 2026-07-23.
//

import Foundation

protocol ImageCaching: Sendable {
    func data(for url: URL) async -> Data?
    func store(_ data: Data, for url: URL) async
}

actor ImageCache: ImageCaching {
    
    static let shared = ImageCache()
    
    private let memoryCache = NSCache<NSURL, NSData>()
    private let diskDirectory: URL
    
    init(diskDirectory: URL? = nil) {
        let caches = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        self.diskDirectory = diskDirectory ?? caches.appendingPathComponent("ImageCache", isDirectory: true)
        try? FileManager.default.createDirectory(at: self.diskDirectory, withIntermediateDirectories: true)
    }
    
    func data(for url: URL) -> Data? {
        if let memoryData = memoryCache.object(forKey: url as NSURL) {
            return memoryData as Data
        }
        
        let fileURL = diskFileURL(for: url)
        guard let diskData = try? Data(contentsOf: fileURL) else {
            return nil
        }
        
        memoryCache.setObject(diskData as NSData, forKey: url as NSURL)
        return diskData
    }
    
    func store(_ data: Data, for url: URL) {
        memoryCache.setObject(data as NSData, forKey: url as NSURL)
        
        let fileURL = diskFileURL(for: url)
        try? data.write(to: fileURL, options: .atomic)
    }
    
    private func diskFileURL(for url: URL) -> URL {
        let fileName = url.absoluteString.data(using: .utf8)!
            .base64EncodedString()
            .replacingOccurrences(of: "/", with: "_")
        return diskDirectory.appendingPathComponent(fileName)
    }
}
