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

- **`async` / `await`** for non-blocking network requests with `URLSession`
- **`@MainActor`** on the view model so UI state updates stay on the main thread
- **`actor`** (`ImageCache`) for thread-safe memory + disk caching
- **Concurrent downloads** using Swift `TaskGroup` so images load in parallel
- **Per-row UI updates** as each download finishes (`loading` → `loaded` / `failed`)
- **Injectable networking** via `HTTPClient` for cleaner architecture and future tests

## Concurrency model

| API | Where | Why |
| --- | --- | --- |
| `async` / `await` | `ImageDownloader`, `loadImages()` | Suspend without blocking the UI while downloading |
| `@MainActor` | `ImageListViewModel` | Keep `images` / UI state updates on the main actor |
| `actor` | `ImageCache` | Serialize cache reads/writes across concurrent tasks |
| `TaskGroup` | `loadImages()` | Run multiple downloads concurrently |

## Architecture

```text
ImageListView
    └── ImageListViewModel (@MainActor, @Observable)
            ├── HTTPClient / ImageDownloader   (async/await)
            └── ImageCaching / ImageCache      (actor)
```

| Layer | Responsibility |
| --- | --- |
| `ImageListView` | Renders list rows from `ImageState` |
| `ImageListViewModel` | Coordinates concurrent loads and publishes UI state on `@MainActor` |
| `ImageDownloader` | Fetches image data with `async` `URLSession` |
| `ImageCache` | `actor`-isolated memory + disk storage for downloaded bytes |

## Requirements covered

| Requirement | Implementation |
| --- | --- |
| Download & display images from URLs | `ImageListViewModel.loadImages()` + `ImageListView` |
| Concurrency / multi-threading | `async`/`await` + `withTaskGroup` overlapping network requests |
| Store downloaded images | `ImageCache` `actor` (memory + disk) |
| Refresh UI when each download finishes | `@MainActor` + `@Observable` updates each index as its task completes |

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
