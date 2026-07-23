# ImageLoaderDemo

SwiftUI demo that downloads and displays images from a list of URLs, with concurrent fetching, caching, and per-image UI updates.

## Problem

Given an array of image URLs, download and display the images.

Follow-ups:

- Use multi-threading / concurrency for downloads
- Store the downloaded image
- Refresh / notify the UI when each download finishes

## Screenshots

| Loading (concurrent fetch in progress) | All images loaded |
| --- | --- |
| ![Loading state](Screenshots/loading.png) | ![Loaded state](Screenshots/loaded.png) |

## Features

- **Concurrent downloads** using Swift `TaskGroup` so images load in parallel
- **Per-row UI updates** as each download finishes (`loading` → `loaded` / `failed`)
- **Image caching** in memory (`NSCache`) and on disk (`Caches/ImageCache`)
- **Injectable networking** via `HTTPClient` for cleaner architecture and future tests

## Architecture

```text
ImageListView
    └── ImageListViewModel (@MainActor, @Observable)
            ├── HTTPClient / ImageDownloader
            └── ImageCaching / ImageCache
```

| Layer | Responsibility |
| --- | --- |
| `ImageListView` | Renders list rows from `ImageState` |
| `ImageListViewModel` | Coordinates concurrent loads and publishes UI state |
| `ImageDownloader` | Fetches image data with `URLSession` |
| `ImageCache` | Stores downloaded bytes in memory + disk |

## Requirements covered

| Requirement | Implementation |
| --- | --- |
| Download & display images from URLs | `ImageListViewModel.loadImages()` + `ImageListView` |
| Concurrency / multi-threading | `withTaskGroup` overlapping network requests |
| Store downloaded images | `ImageCache` (memory + disk) |
| Refresh UI when each download finishes | `@Observable` updates each index as its task completes |

## Run

1. Open `ImageLoaderDemo.xcodeproj` in Xcode
2. Select an iPhone simulator
3. Build and run (`⌘R`)

## Project structure

```text
ImageLoaderDemo/
├── ImageLoaderDemoApp.swift
├── ImageListView.swift
├── ImageListViewModel.swift
├── HTTPClient.swift
├── ImageCache.swift
└── Assets.xcassets/
Screenshots/
LICENSE
README.md
```

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
