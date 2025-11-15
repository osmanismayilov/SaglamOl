//
//  CardPreviewView.swift.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class CardPreviewView: UIView {
    private let numberLabel = UILabel()
    private let nameTitle   = UILabel()
    private let nameValue   = UILabel()
    private let expTitle    = UILabel()
    private let expValue    = UILabel()
    private let chipIcon    = UIImageView(image: UIImage(systemName: "rectangle.and.arrow.up.right.and.arrow.down.left.slash") )

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = AppColors.primary
        layer.cornerRadius = 18

        let topShade = UIView()
        topShade.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        addSubview(topShade)
        topShade.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalToSuperview().multipliedBy(0.45)
        }

        numberLabel.font = .monospacedDigitSystemFont(ofSize: 22, weight: .semibold)
        numberLabel.textColor = .white
        numberLabel.text = "0000 0000 0000 0000"

        nameTitle.text = "Card Holder Name"
        expTitle.text  = "Expiry Date"
        [nameTitle, expTitle].forEach {
            $0.font = .systemFont(ofSize: 12, weight: .regular)
            $0.textColor = UIColor.white.withAlphaComponent(0.85)
        }

        nameValue.text = "John Doe"
        expValue.text  = "04/28"
        [nameValue, expValue].forEach {
            $0.font = .systemFont(ofSize: 14, weight: .bold)
            $0.textColor = .white
        }

        chipIcon.tintColor = .white
        chipIcon.contentMode = .scaleAspectFit

        addSubview(numberLabel)
        addSubview(nameTitle)
        addSubview(nameValue)
        addSubview(expTitle)
        addSubview(expValue)
        addSubview(chipIcon)

        numberLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(20)
            make.top.equalToSuperview().inset(36)
            make.trailing.lessThanOrEqualToSuperview().inset(20)
        }

        nameTitle.snp.makeConstraints { make in
            make.leading.equalTo(numberLabel)
            make.top.equalTo(numberLabel.snp.bottom).offset(20)
        }
        nameValue.snp.makeConstraints { make in
            make.leading.equalTo(nameTitle)
            make.top.equalTo(nameTitle.snp.bottom).offset(2)
        }

        expTitle.snp.makeConstraints { make in
            make.leading.greaterThanOrEqualTo(nameTitle.snp.trailing).offset(24)
            make.trailing.equalToSuperview().inset(80)
            make.centerY.equalTo(nameTitle)
        }
        expValue.snp.makeConstraints { make in
            make.leading.equalTo(expTitle)
            make.top.equalTo(expTitle.snp.bottom).offset(2)
        }

        chipIcon.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.bottom.equalToSuperview().inset(16)
            make.width.height.equalTo(28)
        }
    }

    required init?(coder: NSCoder) { fatalError() }

    func update(numberPretty: String, holder: String, expiry: String) {
        numberLabel.text = numberPretty.isEmpty ? "0000 0000 0000 0000" : numberPretty
        nameValue.text   = holder.isEmpty ? "John Doe" : holder
        expValue.text    = expiry.isEmpty ? "04/28" : expiry
    }
}
