//
//  ContentView.swift
//  ImageLoaderDemo
//
//  Created by gagan joshi on 2026-07-23.
//

import SwiftUI

struct ImageListView: View {
    
    private let viewModel : ImageListViewModel
    
    init(viewModel: ImageListViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        List(viewModel.images.indices, id: \.self) { index in
            
            switch viewModel.images[index] {
            case .loaded(let image):
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100,height: 100)
            case .loading:
                ProgressView()
            case .failed:
                Image(systemName: "exclamationmark.triangle")
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }.task {
            await viewModel.loadImages()
        }
    }
}

#Preview {
    let imageURLs: [URL] = [
        URL(string: "https://picsum.photos/id/10/300/300")!,
        URL(string: "https://picsum.photos/id/20/300/300")!,
        URL(string: "https://picsum.photos/id/30/300/300")!,
        URL(string: "https://picsum.photos/id/40/300/300")!
    ]
    let viewModel = ImageListViewModel(imageURLs: imageURLs)
    ImageListView(viewModel: viewModel)
}
