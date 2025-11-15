//
//  PaymentCard.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import Foundation

struct PaymentCard: Equatable, Codable {
    let id: UUID
    let holderName: String
    let number: String
    let expiry: String
    let cvv: String

    init(id: UUID = UUID(),
         holderName: String,
         number: String,
         expiry: String,
         cvv: String) {
        self.id = id
        self.holderName = holderName
        self.number = number
        self.expiry = expiry
        self.cvv = cvv
    }

    var last4: String { String(number.suffix(4)) }
    var maskedTitle: String { "**** \(last4)" }
}

