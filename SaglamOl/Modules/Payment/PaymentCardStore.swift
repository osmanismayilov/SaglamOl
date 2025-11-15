//
//  PaymentCardStore.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import Foundation

protocol PaymentCardStore {
    func loadCards() -> [PaymentCard]
    func saveCards(_ cards: [PaymentCard])
}

final class UserDefaultsPaymentCardStore: PaymentCardStore {
    private let key = "payment_cards_store_key"

    func loadCards() -> [PaymentCard] {
        guard let data = UserDefaults.standard.data(forKey: key) else {
            return []
        }
        do {
            return try JSONDecoder().decode([PaymentCard].self, from: data)
        } catch {
            print("PaymentCard decode error:", error)
            return []
        }
    }

    func saveCards(_ cards: [PaymentCard]) {
        do {
            let data = try JSONEncoder().encode(cards)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("PaymentCard encode error:", error)
        }
    }
}

