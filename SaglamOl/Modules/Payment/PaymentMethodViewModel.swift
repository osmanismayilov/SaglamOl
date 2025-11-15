//
//  PaymentMethodViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit

final class PaymentMethodViewModel {
    enum Selected {
        case card(PaymentCard)
        case option(PaymentOption.Kind)
    }

    private let store: PaymentCardStore

    private(set) var savedCards: [PaymentCard] = []
    private(set) var sections: [PaymentSection] = []
    private(set) var selected: Selected?

    var onUpdate: (() -> Void)?
    var onSelectionChange: ((Bool) -> Void)?
    var onAddCard: (() -> Void)?

    init(store: PaymentCardStore = UserDefaultsPaymentCardStore()) {
        self.store = store
        self.savedCards = store.loadCards()
        rebuildSections()
    }

    private func rebuildSections() {
        var firstItems: [PaymentOption] = [
            PaymentOption(title: "Add New Card",
                          icon: UIImage(systemName: "creditcard"),
                          kind: .addCard)
        ]

        let cardItems = savedCards.map { card in
            PaymentOption(title: card.maskedTitle,
                          icon: UIImage(systemName: "creditcard.fill"),
                          kind: .savedCard(card.id))
        }
        firstItems.append(contentsOf: cardItems)

        let s1 = PaymentSection(title: "Credit & Debit Card", items: firstItems)
        let s2 = PaymentSection(title: "More Payment Option", items: [
            PaymentOption(title: "Apple Pay",   icon: UIImage(named: "Apple"),  kind: .applePay),
            PaymentOption(title: "Paypal",      icon: UIImage(named: "Paypal"), kind: .paypal),
            PaymentOption(title: "Google Play", icon: UIImage(named: "Google"), kind: .googlePlay)
        ])

        sections = [s1, s2]
        onUpdate?()
        onSelectionChange?(selected != nil)
    }

    func numberOfSections() -> Int { sections.count }
    func numberOfRows(in section: Int) -> Int { sections[section].items.count }
    func title(for section: Int) -> String { sections[section].title }
    func item(at ip: IndexPath) -> PaymentOption { sections[ip.section].items[ip.row] }

    func select(at ip: IndexPath) {
        let opt = item(at: ip)
        switch opt.kind {
        case .addCard:
            onAddCard?()
        case .savedCard(let cid):
            if let c = savedCards.first(where: { $0.id == cid }) {
                selected = .card(c)
            }
        case .applePay, .paypal, .googlePlay:
            selected = .option(opt.kind)
        }
        onSelectionChange?(selected != nil)
        onUpdate?()
    }

    func add(card: PaymentCard) {
        savedCards.insert(card, at: 0)
        selected = .card(card)
        store.saveCards(savedCards)
        rebuildSections()
    }
}

