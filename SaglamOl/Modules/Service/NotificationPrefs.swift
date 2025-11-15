//
//  NotificationPrefs.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol NotificationPrefsStoring {
    func value(for key: String, default def: Bool) -> Bool
    func set(_ value: Bool, for key: String)
}

final class NotificationPrefs: NotificationPrefsStoring {
    static let shared = NotificationPrefs()
    private let defaults = UserDefaults.standard
    private init() {}

    func value(for key: String, default def: Bool) -> Bool {
        if defaults.object(forKey: key) == nil { return def }
        return defaults.bool(forKey: key)
    }

    func set(_ value: Bool, for key: String) {
        defaults.set(value, forKey: key)
    }
}
