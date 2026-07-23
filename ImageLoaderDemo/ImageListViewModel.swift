//
//  ImageListViewModel.swift
//  ImageLoaderDemo
//
//  Created by gagan joshi on 2026-07-23.
//
import SwiftUI


enum ImageState {
    case loading
    case loaded(UIImage)
    case failed
}

@MainActor
@Observable
class ImageListViewModel {
    
    var images: [ImageState] = []
    
    private let imageURLs: [URL]
    private let httpClient: HTTPClient
    private let imageCache: ImageCaching
    
    init(
        imageURLs: [URL],
        httpClient: HTTPClient? = nil,
        imageCache: ImageCaching? = nil
    ) {
        self.imageURLs = imageURLs
        self.httpClient = httpClient ?? ImageDownloader()
        self.imageCache = imageCache ?? ImageCache.shared
        self.images = Array(repeating: .loading, count: imageURLs.count)
    }
    
    func loadImages() async {
        await withTaskGroup(of: (Int, Result<Data, Error>).self) { group in
            for (index, url) in imageURLs.enumerated() {
                let httpClient = self.httpClient
                let imageCache = self.imageCache
                
                group.addTask {
                    if let cached = await imageCache.data(for: url) {
                        return (index, .success(cached))
                    }
                    
                    do {
                        let (data, _) = try await httpClient.downloadData(from: url)
                        await imageCache.store(data, for: url)
                        return (index, .success(data))
                    } catch {
                        return (index, .failure(error))
                    }
                }
            }
            
            for await (index, result) in group {
                switch result {
                case .success(let data):
                    if let image = UIImage(data: data) {
                        images[index] = .loaded(image)
                    } else {
                        images[index] = .failed
                    }
                case .failure:
                    images[index] = .failed
                }
            }
        }
    }
}
