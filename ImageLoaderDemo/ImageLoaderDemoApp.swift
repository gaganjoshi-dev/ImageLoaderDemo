//
//  ImageLoaderDemoApp.swift
//  ImageLoaderDemo
//
//  Created by gagan joshi on 2026-07-23.
//

import SwiftUI

@main
struct ImageLoaderDemoApp: App {
    var body: some Scene {
        WindowGroup {
            let imageURLs: [URL] = [
                URL(string: "https://picsum.photos/id/10/100/100")!,
                URL(string: "https://picsum.photos/id/20/100/100")!,
                URL(string: "https://picsum.photos/id/30/100/100")!,
                URL(string: "https://picsum.photos/id/40/100/100")!
            ]
            let viewModel = ImageListViewModel(imageURLs: imageURLs)
            ImageListView(viewModel: viewModel)
        }
    }
}
