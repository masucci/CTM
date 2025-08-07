//
//  Book.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

struct SubjectResponseRaw: Decodable {
    struct WorkRaw: Decodable {
        
        struct AuthorRaw: Decodable {
            let key: String
            let name: String
        }
        
        let key: String
        let title: String
        let coverID: Int?
        let authors: [AuthorRaw]
        
        enum CodingKeys: String, CodingKey {
            case key, title, authors
            case coverID = "cover_id"
        }
    }
    
    let works: [WorkRaw]
}


