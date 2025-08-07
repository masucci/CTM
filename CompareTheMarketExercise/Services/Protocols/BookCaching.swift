//
//  BookCaching.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

protocol BookCaching {
    func save(books: [Book])
    func load() -> [Book]?
}
