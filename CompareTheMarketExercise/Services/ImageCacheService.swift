//
//  ImageCacheService.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import UIKit

final class ImageCacheService: ImageCaching {
    
    private let memoryCache = NSCache<NSString, UIImage>()

    func getImage(forKey key: String) -> UIImage? {
        let cacheKey = NSString(string: key)
        return memoryCache.object(forKey: cacheKey)
    }

    func setImage(_ image: UIImage, forKey key: String) {
        let cacheKey = NSString(string: key)
        memoryCache.setObject(image, forKey: cacheKey)
    }
}
