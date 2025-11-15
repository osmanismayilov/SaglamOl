//
//  ImageLoader.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 27.10.25.
//

import UIKit
import Kingfisher

final class ImageLoader {
    static let shared = ImageLoader()
    private let cache = NSCache<NSString, UIImage>()

    func load(_ urlString: String, completion: @escaping (UIImage?) -> Void) {
        if let cached = cache.object(forKey: urlString as NSString) {
            completion(cached)
            return
        }

        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        KingfisherManager.shared.retrieveImage(with: url) { result in
            switch result {
            case .success(let value):
                let image = value.image
                self.cache.setObject(image, forKey: urlString as NSString)
                completion(image)
            case .failure:
                completion(nil)
            }
        }
    }
}

