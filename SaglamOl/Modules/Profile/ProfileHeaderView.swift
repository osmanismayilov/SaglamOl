//
//  ProfileHeaderView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class ProfileHeaderView: UIView {
    let backButton: UIButton = {
        $0.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        $0.tintColor = UIColor.systemBlue
        $0.accessibilityLabel = "Back"
        return $0
    }(UIButton(type: .system))

    private let titleLabel: UILabel = {
        $0.text = "My Profile"
        $0.font = .systemFont(ofSize: 28, weight: .bold)
        $0.textColor = .label
        return $0
    }(UILabel())

    private let avatarContainer = UIView()

    let avatarImageView: UIImageView = {
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.image = UIImage(named: "avatar") ?? UIImage(systemName: "person.fill")
        $0.backgroundColor = UIColor.secondarySystemBackground
        return $0
    }(UIImageView())

    let editButton: UIButton = {
        $0.setImage(UIImage(systemName: "paperclip.circle.fill"), for: .normal)
        $0.tintColor = UIColor.systemBlue
        $0.backgroundColor = .systemBackground
        $0.layer.cornerRadius = 22
        $0.clipsToBounds = true
        return $0
    }(UIButton(type: .system))

    let nameLabel: UILabel = {
        $0.text = "John Doe"
        $0.font = .systemFont(ofSize: 28, weight: .heavy)
        $0.textColor = .label
        return $0
    }(UILabel())

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        backgroundColor = .systemBackground
        addSubview(backButton)
        addSubview(titleLabel)
        addSubview(avatarContainer)
        avatarContainer.addSubview(avatarImageView)
        avatarContainer.addSubview(editButton)
        addSubview(nameLabel)

        backButton.snp.makeConstraints { make in
            make.top.equalTo(self.safeAreaLayoutGuide.snp.top).offset(8)
            make.leading.equalToSuperview().inset(20)
            make.size.equalTo(36)
        }

        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton.snp.centerY)
            make.centerX.equalToSuperview()
        }

        avatarContainer.snp.makeConstraints { make in
            make.top.equalTo(backButton.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }

        avatarImageView.snp.makeConstraints { make in
            make.size.equalTo(128)
            make.edges.equalToSuperview()
        }

        editButton.snp.makeConstraints { make in
            make.size.equalTo(44)
            make.bottom.equalTo(avatarContainer.snp.bottom).offset(4)
            make.trailing.equalTo(avatarContainer.snp.trailing).offset(4)
        }

        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(avatarContainer.snp.bottom).offset(12)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        avatarImageView.layer.cornerRadius = avatarImageView.bounds.width / 2
    }

    func set(name: String, avatar: UIImage?) {
        nameLabel.text = name
        if let avatar { avatarImageView.image = avatar }
    }
}
