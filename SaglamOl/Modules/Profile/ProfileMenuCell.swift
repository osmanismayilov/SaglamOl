//
//  ProfileMenuCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class ProfileMenuCell: UITableViewCell {
    static let reuseID = "ProfileMenuCell"

    private let iconWrapper: UIView = {
        $0.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
        $0.layer.cornerRadius = 28
        return $0
    }(UIView())

    private let iconView: UIImageView = {
        $0.contentMode = .scaleAspectFit
        $0.tintColor = .systemBlue
        return $0
    }(UIImageView())

    private let titleLabel: UILabel = {
        $0.font = .systemFont(ofSize: 22, weight: .semibold)
        $0.textColor = .label
        return $0
    }(UILabel())

    private let chevron: UIImageView = {
        $0.tintColor = .tertiaryLabel
        $0.contentMode = .scaleAspectFit
        return $0
    }(UIImageView(image: UIImage(systemName: "chevron.right")))

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        contentView.addSubview(iconWrapper)
        iconWrapper.addSubview(iconView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(chevron)

        iconWrapper.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(20)
            make.centerY.equalToSuperview()
            make.size.equalTo(56)
        }

        iconView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(28)
        }

        chevron.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(20)
            make.centerY.equalToSuperview()
            make.size.equalTo(18)
        }

        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(iconWrapper.snp.trailing).offset(16)
            make.trailing.lessThanOrEqualTo(chevron.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
        }
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func configure(with item: MenuItem) {
        titleLabel.text = item.title
        iconView.image = UIImage(systemName: item.icon)
    }
}
