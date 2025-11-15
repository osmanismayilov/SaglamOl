//
//  PaymentOptionCell.swift.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class PaymentOptionCell: UITableViewCell {
    static let reuseID = "PaymentOptionCell"

    private let card = UIView()
    private let iconWrap = UIView()
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let radio = RadioButton()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        card.backgroundColor = AppColors.cardFill
        card.layer.cornerRadius = 16
        card.layer.borderWidth = 1
        card.layer.borderColor = AppColors.stroke.cgColor

        iconWrap.layer.cornerRadius = 12
        iconWrap.backgroundColor = .clear

        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = AppColors.primary

        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        titleLabel.textColor = AppColors.primary

        contentView.addSubview(card)
        card.addSubview(iconWrap)
        iconWrap.addSubview(iconView)
        card.addSubview(titleLabel)
        card.addSubview(radio)

        card.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview().inset(6)
            make.leading.trailing.equalToSuperview().inset(16)
            make.height.greaterThanOrEqualTo(56)
        }

        iconWrap.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(36)
        }

        iconView.snp.makeConstraints { $0.edges.equalToSuperview().inset(6) }

        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(iconWrap)
            make.leading.equalTo(iconWrap.snp.trailing).offset(12)
            make.trailing.lessThanOrEqualTo(radio.snp.leading).offset(-12)
        }

        radio.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(24)
        }
    }

    required init?(coder: NSCoder) { fatalError() }

    func configure(with option: PaymentOption, selected: Bool) {
        titleLabel.text = option.title
        iconView.image = option.icon
        radio.isSelected = selected
    }
}
