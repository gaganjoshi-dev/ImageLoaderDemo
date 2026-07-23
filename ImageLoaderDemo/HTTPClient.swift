//
//  HTTPClient.swift
//  ImageLoaderDemo
//
//  Created by gagan joshi on 2026-07-23.
//
import Foundation

protocol HTTPClient: Sendable {
    func downloadData(from url: URL) async throws ->  (Data, URLResponse)
}

final class ImageDownloader: HTTPClient, Sendable {
    
    let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func downloadData(from url: URL) async throws -> (Data, URLResponse) {
        
        if url == URL(string: "https://picsum.photos/id/20/100/100") {
            try await Task.sleep(for: .seconds(10))
        }
        
        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return (data, response)
    }

}
