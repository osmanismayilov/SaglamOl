//
//  PasswordHeaderView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class PasswordHeaderView: UIView {
    let backButton: UIButton = {
        $0.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        $0.tintColor = .systemBlue
        return $0
    }(UIButton(type: .system))

    private let titleLabel: UILabel = {
        $0.text = "Password Manager"
        $0.font = .systemFont(ofSize: 26, weight: .bold)
        $0.textColor = .label
        return $0
    }(UILabel())

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        addSubview(backButton)
        addSubview(titleLabel)

        backButton.snp.makeConstraints { make in
            make.top.equalTo(self.safeAreaLayoutGuide.snp.top).offset(8)
            make.leading.equalToSuperview().inset(20)
            make.size.equalTo(36)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
