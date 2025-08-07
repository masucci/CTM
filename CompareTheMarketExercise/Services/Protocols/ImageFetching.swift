//
//  ImageFetching.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import UIKit

protocol ImageFetching {
    func fetchImage(from url: URL) async throws -> UIImage
}
