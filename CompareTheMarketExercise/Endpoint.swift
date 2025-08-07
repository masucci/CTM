//
//  Endpoint.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

// COMMENT FOR REVIEWER: This endpoint enum is a bit limited
// we could improve and make it more flexible to manage different
// use case
enum Endpoint {
    case scienceFictionBooks(limit: Int)
    
    var url: URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "openlibrary.org"
        components.path = path
        components.queryItems = queryItems
        return components.url
    }
    
    private var path: String {
        switch self {
        case .scienceFictionBooks:
            return "/subjects/science_fiction.json"
        }
    }
    
    private var queryItems: [URLQueryItem] {
        switch self {
        case .scienceFictionBooks(let limit):
            return [URLQueryItem(name: "limit", value: String(limit))]
        }
    }
}
