//
//  SettingsItem.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

struct SettingsItem {
    enum Kind { case normal, destructive }
    let icon: String
    let title: String
    let kind: Kind
}
