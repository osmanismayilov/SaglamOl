//
//  HomeModels.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit

struct DoctorCardViewModel {
    let name: String
    let specialty: String
    let ratingText: String
    let reviewsText: String
    var isFavorite: Bool
    let avatar: UIImage?
    let avatarURL: String?
}
