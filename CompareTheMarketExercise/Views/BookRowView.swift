//
//  BookRowView.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import SwiftUI

struct BookRowView: View {
    let book: Book
    let image: UIImage?
    let viewModel: BookListViewModel

    var body: some View {
        HStack(spacing: 16) {
            
            Group {
                if let image = image {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } else {
                    ZStack {
                        Color(.systemGray6)
                        Image(systemName: "book.closed")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .frame(width: 80, height: 120)
            .cornerRadius(8)
            .shadow(radius: 3)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(book.title)
                    .font(.headline)
                Text(book.author)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
        }
        .padding(.vertical, 8)
        .onAppear {
            viewModel.loadCover(for: book)
        }
    }
}
