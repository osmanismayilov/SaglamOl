//
//  EditHeaderView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class EditHeaderView: UIView {
    let backButton: UIButton = {
        $0.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        $0.tintColor = .systemBlue
        return $0
    }(UIButton(type: .system))

    private let titleLabel: UILabel = {
        $0.text = "Profile"
        $0.font = .systemFont(ofSize: 26, weight: .bold)
        $0.textColor = .label
        return $0
    }(UILabel())

    let settingsButton: UIButton = {
        $0.setImage(UIImage(systemName: "gearshape.fill"), for: .normal)
        $0.tintColor = .systemBlue
        return $0
    }(UIButton(type: .system))

    private let avatarContainer = UIView()

    let avatarImageView: UIImageView = {
        $0.image = UIImage(named: "avatar") ?? UIImage(systemName: "person.fill")
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.backgroundColor = .secondarySystemBackground
        return $0
    }(UIImageView())

    let editAvatarButton: UIButton = {
        $0.setImage(UIImage(systemName: "paperclip.circle.fill"), for: .normal)
        $0.tintColor = .systemBlue
        $0.backgroundColor = .systemBackground
        $0.layer.cornerRadius = 18
        $0.clipsToBounds = true
        return $0
    }(UIButton(type: .system))

    override init(frame: CGRect) {
        super.init(frame: frame); setup()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        backgroundColor = .systemBackground
        addSubview(backButton)
        addSubview(titleLabel)
        addSubview(settingsButton)
        addSubview(avatarContainer)
        avatarContainer.addSubview(avatarImageView)
        avatarContainer.addSubview(editAvatarButton)

        backButton.snp.makeConstraints { make in
            make.top.equalTo(self.safeAreaLayoutGuide.snp.top).offset(8)
            make.leading.equalToSuperview().inset(20)
            make.size.equalTo(36)
        }
        settingsButton.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.trailing.equalToSuperview().inset(20)
            make.size.equalTo(28)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
        }
        avatarContainer.snp.makeConstraints { make in
            make.top.equalTo(backButton.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        avatarImageView.snp.makeConstraints { make in
            make.size.equalTo(120)
            make.edges.equalToSuperview()
        }
        editAvatarButton.snp.makeConstraints { make in
            make.size.equalTo(36)
            make.trailing.equalTo(avatarContainer.snp.trailing).offset(6)
            make.bottom.equalTo(avatarContainer.snp.bottom).offset(6)
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        avatarImageView.layer.cornerRadius = avatarImageView.bounds.width/2
    }
}

