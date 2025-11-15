//
//  RadioButton.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class RadioButton: UIControl {
    private let outer = UIView()
    private let inner = UIView()

    override var isSelected: Bool { didSet { updateUI() } }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(outer)
        outer.addSubview(inner)

        outer.layer.borderWidth = 2
        outer.layer.cornerRadius = 12
        outer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.height.equalTo(24)
        }

        inner.layer.cornerRadius = 7
        inner.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(14)
        }
        updateUI()
    }

    private func updateUI() {
        outer.layer.borderColor = AppColors.primary.cgColor
        inner.backgroundColor = isSelected ? AppColors.primary : .clear
        inner.layer.borderWidth = isSelected ? 0 : 0
    }

    required init?(coder: NSCoder) { fatalError() }
}
