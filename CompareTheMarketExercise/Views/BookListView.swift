//
//  BookListView.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

import SwiftUI

struct BookListView: View {
    @StateObject var viewModel: BookListViewModel
    
    var body: some View {
        NavigationView {
            Group {
                switch viewModel.state {
                case .loading:
                    // COMMENT FOR REVIEWER: Not localised
                    // The strings could come from another file
                    // This would simplify an eventual localisation later
                    ProgressView("Fetching Books...")
                    
                case .success(let books):
                    List(books) { book in
                        let image = viewModel.coverImages[book.coverURL]
                        BookRowView(book: book, image: image, viewModel: viewModel)
                    }
                    
                case .error(let message):
                    ErrorView(message: message) {
                        Task { await viewModel.loadBooks() }
                    }
                }
            }
            .navigationTitle("Science Fiction Books")
            .task {
                await viewModel.loadBooks()
            }
        }
    }
}
