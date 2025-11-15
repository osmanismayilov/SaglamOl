//
//  NotificationSettingsViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation
import UIKit

protocol NotificationSettingsViewModeling: AnyObject {
    
    var onReload: (() -> Void)? { get set }
    var onRowUpdate: ((IndexPath) -> Void)? { get set }

    func numberOfRows() -> Int
    func item(at indexPath: IndexPath) -> NotificationToggleItem

    func viewDidLoad()
    func toggle(at indexPath: IndexPath, to isOn: Bool)
}

final class NotificationSettingsViewModel: NotificationSettingsViewModeling {

    var onReload: (() -> Void)?
    var onRowUpdate: ((IndexPath) -> Void)?

    private var items: [NotificationToggleItem] = []
    private let prefs: NotificationPrefsStoring

    init(prefs: NotificationPrefsStoring = NotificationPrefs.shared) {
        self.prefs = prefs
    }

    func viewDidLoad() {
        items = [
            .init(key: "notif.general",  title: "General Notification", isOn: prefs.value(for: "notif.general",  default: true)),
            .init(key: "notif.sound",    title: "Sound",               isOn: prefs.value(for: "notif.sound",    default: true)),
            .init(key: "notif.soundcall",title: "Sound Call",          isOn: prefs.value(for: "notif.soundcall",default: true)),
            .init(key: "notif.vibrate",  title: "Vibrate",             isOn: prefs.value(for: "notif.vibrate",  default: false)),
            .init(key: "notif.special",  title: "Special Offers",      isOn: prefs.value(for: "notif.special",  default: false)),
            .init(key: "notif.payments", title: "Payments",            isOn: prefs.value(for: "notif.payments", default: true)),
            .init(key: "notif.promo",    title: "Promo And Discount",  isOn: prefs.value(for: "notif.promo",    default: false)),
            .init(key: "notif.cashback", title: "Cashback",            isOn: prefs.value(for: "notif.cashback", default: true)),
        ]
        onReload?()
    }

    func numberOfRows() -> Int { items.count }

    func item(at indexPath: IndexPath) -> NotificationToggleItem {
        items[indexPath.row]
    }

    func toggle(at indexPath: IndexPath, to isOn: Bool) {
        var item = items[indexPath.row]
        item.isOn = isOn
        items[indexPath.row] = item
        prefs.set(isOn, for: item.key)
        onRowUpdate?(indexPath)
    }
}
