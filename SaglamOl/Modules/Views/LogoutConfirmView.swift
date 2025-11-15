//
//  LogoutConfirmView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class LogoutConfirmView: UIView {
    let titleLabel: UILabel = {
        $0.text = "Logout"
        $0.font = .systemFont(ofSize: 24, weight: .bold)
        $0.textAlignment = .center
        $0.textColor = .label
        return $0
    }(UILabel())

    let messageLabel: UILabel = {
        $0.text = "are you sure you want to log out?"
        $0.font = .systemFont(ofSize: 16)
        $0.textAlignment = .center
        $0.textColor = .label
        $0.numberOfLines = 0
        return $0
    }(UILabel())

    let cancelButton: UIButton = {
        $0.setTitle("Cancel", for: .normal)
        $0.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
        $0.setTitleColor(.systemBlue, for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        $0.layer.cornerRadius = 24
        return $0
    }(UIButton(type: .system))

    let confirmButton: UIButton = {
        $0.setTitle("Yes, Logout", for: .normal)
        $0.backgroundColor = .systemBlue
        $0.setTitleColor(.white, for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        $0.layer.cornerRadius = 24
        return $0
    }(UIButton(type: .system))

    private let buttonsStack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        layer.cornerRadius = 28
        layer.masksToBounds = true
        setup()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        addSubview(titleLabel)
        addSubview(messageLabel)
        buttonsStack.axis = .horizontal
        buttonsStack.distribution = .fillEqually
        buttonsStack.spacing = 16
        addSubview(buttonsStack)
        buttonsStack.addArrangedSubview(cancelButton)
        buttonsStack.addArrangedSubview(confirmButton)

        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().inset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        messageLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        buttonsStack.snp.makeConstraints { make in
            make.top.equalTo(messageLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(56)
            make.bottom.equalToSuperview().inset(20)
        }
    }
}
