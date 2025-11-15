//
//  Theme.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit

extension UIColor {
    func withAlpha(_ a: CGFloat) -> UIColor { withAlphaComponent(a) }
}

enum AppColors {
    static let bg         = UIColor.systemBackground
    static let primary    = UIColor(red: 74/255, green: 111/255, blue: 1.0, alpha: 1)
    static let primaryDim = primary.withAlpha(0.4)
    static let text       = UIColor.label
    static let subText    = UIColor.secondaryLabel
    static let cardFill   = AppColors.primary.withAlphaComponent(0.08)
    static let stroke     = AppColors.primary.withAlphaComponent(0.25)
}

extension UIButton {
    func applyPrimary(enabled: Bool) {
        isEnabled = enabled
        backgroundColor = enabled ? AppColors.primary : AppColors.primaryDim
        setTitleColor(.white.withAlpha(enabled ? 1.0 : 0.9), for: .normal)
    }
}
