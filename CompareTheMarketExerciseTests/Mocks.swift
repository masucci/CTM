//
//  Mocks.swift
//  CompareTheMarketExerciseTests
//
//  Created by Lorenzo Personal on 05/08/2025.
//

// COMMENT FOR REVIEWER:

import XCTest
@testable import CompareTheMarketExercise
import UIKit

final class MockBookFetcher: BookFetching {
    var result: Result<[Book], Error> = .success([])
    func fetchBooks() async throws -> [Book] {
        return try result.get()
    }
}

final class MockBookCacher: BookCaching {
    var cachedBooks: [Book]?
    
    func save(books: [Book]) {
        cachedBooks = books
    }
    
    func load() -> [Book]? {
        return cachedBooks
    }
}

final class MockImageFetcher: ImageFetching {
    var result: Result<UIImage, Error> = .success(UIImage())
    
    func fetchImage(from url: URL) async throws -> UIImage {
        return try result.get()
    }
}

final class MockImageCacher: ImageCaching {
    private var cache = [String: UIImage]()
    
    func getImage(forKey key: String) -> UIImage? {
        return cache[key]
    }
    
    func setImage(_ image: UIImage, forKey key: String) {
        cache[key] = image
    }
}
