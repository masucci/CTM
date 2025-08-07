//
//  BookListViewModel.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import UIKit

@MainActor
final class BookListViewModel: ObservableObject {
    
    enum ViewState: Equatable {
        case loading
        case success(books: [Book])
        case error(message: String)
    }
    
    @Published private(set) var state: ViewState = .loading
    @Published private(set) var coverImages: [URL?: UIImage] = [:]
    
    private let bookFetcher: BookFetching
    private let bookCacher: BookCaching
    private let imageCacher: ImageCaching
    private let imageFetcher: ImageFetching
    
    init(bookFetcher: BookFetching,
         bookCacher: BookCaching,
         imageCacher: ImageCaching,
         imageFetcher: ImageFetching) {
        self.bookFetcher = bookFetcher
        self.bookCacher = bookCacher
        self.imageCacher = imageCacher
        self.imageFetcher = imageFetcher
    }
    
    func loadBooks() async {
        do {
            let books = try await bookFetcher.fetchBooks()
            state = .success(books: books)
            bookCacher.save(books: books)
        } catch {
            if let cachedBooks = bookCacher.load(), !cachedBooks.isEmpty {
                state = .success(books: cachedBooks)
            } else {
                state = .error(message: "Could not load books. Please check your internet connection and try again")
            }
        }
    }
    
    func loadCover(for book: Book) {
        guard let url = book.coverURL else { return }
        guard coverImages[url] == nil else { return }
        
        if let cachedImage = imageCacher.getImage(forKey: url.absoluteString) {
            coverImages[url] = cachedImage
            return
        }
        
        Task {
            do {
                let loadedImage = try await imageFetcher.fetchImage(from: url)
                imageCacher.setImage(loadedImage, forKey: url.absoluteString)
                coverImages[url] = loadedImage
            } catch {
                // COMMENT FOR REVIEWER: Throw an error and make the app
                // react in case it fails
                print("Cover load failed for \(url.absoluteString): \(error)")
            }
        }
    }
}
