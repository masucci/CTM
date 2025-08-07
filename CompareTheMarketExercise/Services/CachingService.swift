//
//  CachingService.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import Foundation

final class CachingService: BookCaching {
    
    private var cacheURL: URL {
        // COMMENT FOR REVIEWER: Here we are hardcoding the name of the Path component for simplicity
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0].appendingPathComponent("books.json")
    }
    
    func save(books: [Book]) {
        do {
            let data = try JSONEncoder().encode(books)
            try data.write(to: cacheURL, options: .atomic)
        } catch {
            // COMMENT FOR REVIEWER: In a real app, this would be logged to a monitoring service.
            // We could also manage throw an error and decide how we want the app to react.
            print("CachingService Error: Failed to save books. \(error.localizedDescription)")
        }
    }
    
    func load() -> [Book]? {
        guard FileManager.default.fileExists(atPath: cacheURL.path) else { return nil }
        
        do {
            let data = try Data(contentsOf: cacheURL)
            return try JSONDecoder().decode([Book].self, from: data)
        } catch {
            // COMMENT FOR REVIEWER: Same as above. We could also implement OSLogger
            // instead of print, this is a better practice to log info for debugging
            print("CachingService Error: Failed to load books. \(error.localizedDescription)")
            try? FileManager.default.removeItem(at: cacheURL)
            return nil
        }
    }

}
