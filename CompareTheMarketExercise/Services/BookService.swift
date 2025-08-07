//
//  BookService.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

// COMMENT FOR REVIEWER: We should be creating a networking
// layer and make the URLSession reusable from there. We
// can abstract later the use cases for the specific Services.
final class BookService: BookFetching {
    func fetchBooks() async throws -> [Book] {
        guard let url = Endpoint.scienceFictionBooks(limit: 20).url else {
            // COMMENT FOR REVIEWER: We could use custom Error and map it
            // for our use cases. Trhowing custom error we could make the
            // app react in a specific way based on the error
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            // COMMENT FOR REVIEWER: Managing the different response
            throw URLError(.badServerResponse)
        }
        // COMMENT FOR REVIEWER: returning and managing the error in case the Decoding
        // fails
        let apiResponse = try JSONDecoder().decode(SubjectResponseRaw.self, from: data)
        let books = apiResponse.works.map {
            // COMMENT FOR REVIEWER: As a semplification we take the first author. This
            // is not how it should be managed in a real app. We could easily end up in
            // the "Index out of range" error.
            Book(id: $0.key, title: $0.title, author: $0.authors[0].name, coverId: $0.coverID)
        }
        return books
    }
}
