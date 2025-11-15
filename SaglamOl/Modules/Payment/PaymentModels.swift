//
//  PaymentModels.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit

struct PaymentOption: Equatable {
    enum Kind: Equatable {
        case addCard
        case savedCard(UUID)
        case applePay, paypal, googlePlay
    }

    let id: UUID = .init()
    let title: String
    let icon: UIImage?
    let kind: Kind

    static func == (lhs: PaymentOption, rhs: PaymentOption) -> Bool {
        lhs.id == rhs.id
    }
}

struct PaymentSection {
    let title: String
    let items: [PaymentOption]
}
