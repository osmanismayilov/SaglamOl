//
//  RoundedField.swift.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class RoundedField: UIView {
    let titleLabel = UILabel()
    let textField  = UITextField()

    init(title: String, placeholder: String) {
        super.init(frame: .zero)

        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        titleLabel.textColor = AppColors.text

        let container = UIView()
        container.backgroundColor = AppColors.primary.withAlphaComponent(0.08)
        container.layer.cornerRadius = 22
        container.layer.borderWidth = 1
        container.layer.borderColor = AppColors.stroke.cgColor

        textField.borderStyle = .none
        textField.font = .systemFont(ofSize: 16, weight: .semibold)
        textField.textColor = AppColors.primary
        textField.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: AppColors.primary.withAlphaComponent(0.5)]
        )

        addSubview(titleLabel)
        addSubview(container)
        container.addSubview(textField)

        titleLabel.snp.makeConstraints { $0.top.leading.trailing.equalToSuperview() }
        container.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview()
            $0.height.equalTo(56)
            $0.bottom.equalToSuperview()
        }
        textField.snp.makeConstraints { $0.edges.equalToSuperview().inset(16) }
    }
    required init?(coder: NSCoder) { fatalError() }
}
