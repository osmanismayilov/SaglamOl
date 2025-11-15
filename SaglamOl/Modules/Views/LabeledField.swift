//
//  LabeledField.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class LabeledField: UIView {
    let titleLabel: UILabel = {
        $0.font = .systemFont(ofSize: 20, weight: .semibold)
        $0.textColor = .label
        return $0
    }(UILabel())

    let containerView: UIView = {
        $0.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.08)
        $0.layer.cornerRadius = 16
        $0.layer.masksToBounds = true
        $0.layer.borderWidth = 1
        $0.layer.borderColor = UIColor.clear.cgColor
        return $0
    }(UIView())

    let textField: UITextField = {
        $0.borderStyle = .none
        $0.textColor = .label
        $0.tintColor = .systemBlue
        $0.clearButtonMode = .whileEditing
        $0.returnKeyType = .done
        $0.autocorrectionType = .no
        return $0
    }(UITextField())

    init(title: String, placeholder: String) {
        super.init(frame: .zero)
        titleLabel.text = title
        textField.placeholder = placeholder
        setup()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        addSubview(titleLabel)
        addSubview(containerView)
        containerView.addSubview(textField)

        titleLabel.snp.makeConstraints { $0.top.leading.trailing.equalToSuperview() }
        containerView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(56)
            make.bottom.equalToSuperview()
        }
        textField.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
        }
    }

    func setValidation(isValid: Bool) {
        containerView.layer.borderColor = isValid ? UIColor.clear.cgColor : UIColor.systemRed.cgColor
    }
}

