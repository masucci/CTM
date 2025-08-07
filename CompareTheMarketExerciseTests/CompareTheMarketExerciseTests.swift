//
//  CompareTheMarketExerciseTests.swift
//  CompareTheMarketExerciseTests
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import XCTest
@testable import CompareTheMarketExercise

@MainActor
final class BookListViewModelTests: XCTestCase {
    
    var viewModel: BookListViewModel!
    var mockBookFetcher: MockBookFetcher!
    var mockBookCacher: MockBookCacher!
    var mockImageFetcher: MockImageFetcher!
    var mockImageCacher: MockImageCacher!
    
    override func setUp() {
        super.setUp()
        mockBookFetcher = MockBookFetcher()
        mockBookCacher = MockBookCacher()
        mockImageFetcher = MockImageFetcher()
        mockImageCacher = MockImageCacher()
        viewModel = BookListViewModel(
            bookFetcher: mockBookFetcher,
            bookCacher: mockBookCacher,
            imageCacher: mockImageCacher,
            imageFetcher: mockImageFetcher
        )
    }
    
    func testLoadBooksSuccess() async {
        let books = [Book(id: "1", title: "Test", author: "Author", coverId: 123)]
        mockBookFetcher.result = .success(books)
        
        await viewModel.loadBooks()
        
        XCTAssertEqual(viewModel.state, .success(books: books))
        XCTAssertEqual(mockBookCacher.cachedBooks, books)
    }
    
    func testLoadBooksFailureWithCache() async {
        let cachedBooks = [Book(id: "2", title: "Cached", author: "Author", coverId: 456)]
        mockBookFetcher.result = .failure(URLError(.notConnectedToInternet))
        mockBookCacher.cachedBooks = cachedBooks
        
        await viewModel.loadBooks()
        
        XCTAssertEqual(viewModel.state, .success(books: cachedBooks))
    }
    
    func testLoadBooksFailureWithNoCache() async {
        mockBookFetcher.result = .failure(URLError(.notConnectedToInternet))
        mockBookCacher.cachedBooks = nil
        
        await viewModel.loadBooks()
        
        XCTAssertEqual(viewModel.state, .error(message: "Could not load books. Please check your internet connection and try again"))
    }
    
    func testLoadCoverUsesCache() {
        let book = Book(id: "1", title: "Test", author: "Author", coverId: 789)
        let url = book.coverURL!
        let image = UIImage()
        
        mockImageCacher.setImage(image, forKey: url.absoluteString)
        
        viewModel.loadCover(for: book)
        
        XCTAssertEqual(viewModel.coverImages[url], image)
    }
    
    func testLoadCoverFetchesImage() async {
        let book = Book(id: "1", title: "Test", author: "Author", coverId: 789)
        let url = book.coverURL!
        let image = UIImage()
        
        mockImageFetcher.result = .success(image)
        
        await viewModel.loadBooks()
        
        viewModel.loadCover(for: book)
        try? await Task.sleep(nanoseconds: 500_000_000)
        
        XCTAssertEqual(viewModel.coverImages[url], image)
    }
}
