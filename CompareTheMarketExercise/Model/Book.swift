//
//  Book.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

struct Book: Codable, Identifiable, Equatable {
    let id: String
    let title: String
    let author: String
    let coverId: Int?
    // COMMENT FOR REVIEWER: A better solution could be to manage the
    // coverURL in a different way. This url could be constructed and could come from elsewhere
    // to stick in the time I put it here for now.
    var coverURL: URL? {
        guard let coverId = coverId else { return nil }
        return URL(string: "https://covers.openlibrary.org/b/id/\(coverId)-M.jpg")
    }
}

