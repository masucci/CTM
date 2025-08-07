//
//  BookFetching.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

protocol BookFetching {
    func fetchBooks() async throws -> [Book]
}
