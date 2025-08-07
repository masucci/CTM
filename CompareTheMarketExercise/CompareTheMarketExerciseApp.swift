//
//  CompareTheMarketExerciseApp.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import SwiftUI

@main
struct CompareTheMarketExerciseApp: App {
    var body: some Scene {
        WindowGroup {
            // COMMENT FOR REVIEWER: In a real app we would probably implement
            // a dependency container to deal with the services and also a
            // coordinator to separate the navigation concerns from the view.
            let bookFetcher = BookService()
            let bookCacher = CachingService()
            let imageCacher = ImageCacheService()
            let imageFetcher = URLSessionImageFetcher()
            let vm = BookListViewModel(bookFetcher: bookFetcher,
                                       bookCacher: bookCacher,
                                       imageCacher: imageCacher,
                                       imageFetcher: imageFetcher)
            BookListView(viewModel: vm)
        }
    }
}
