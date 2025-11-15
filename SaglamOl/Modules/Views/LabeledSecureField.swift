//
//  LabeledSecureField.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class LabeledSecureField: UIView {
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
        $0.isSecureTextEntry = true
        $0.borderStyle = .none
        $0.textColor = .label
        $0.tintColor = .systemBlue
        $0.autocorrectionType = .no
        $0.autocapitalizationType = .none
        $0.returnKeyType = .done
        return $0
    }(UITextField())

    private let visibilityButton: UIButton = {
        $0.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        $0.tintColor = .tertiaryLabel
        return $0
    }(UIButton(type: .system))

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
        containerView.addSubview(visibilityButton)

        titleLabel.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
        }
        containerView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(56)
            make.bottom.equalToSuperview()
        }
        visibilityButton.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }
        textField.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.trailing.equalTo(visibilityButton.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
        }

        visibilityButton.addTarget(self, action: #selector(toggleVisibility), for: .touchUpInside)
    }

    @objc private func toggleVisibility() {
        textField.isSecureTextEntry.toggle()
        let img = textField.isSecureTextEntry ? "eye.slash" : "eye"
        visibilityButton.setImage(UIImage(systemName: img), for: .normal)
        let txt = textField.text
        textField.text = nil
        textField.text = txt
    }

    func setValidation(isValid: Bool) {
        containerView.layer.borderColor = isValid ? UIColor.clear.cgColor : UIColor.systemRed.cgColor
    }
}

