//
//  ImageFetcher.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import UIKit

final class URLSessionImageFetcher: ImageFetching {
    func fetchImage(from url: URL) async throws -> UIImage {
        let (data, _) = try await URLSession.shared.data(from: url)
        guard let image = UIImage(data: data) else {
            // COMMENT FOR REVIEWER: Define a custom error for better context
            throw URLError(.cannotDecodeContentData)
        }
        return image
    }
}
