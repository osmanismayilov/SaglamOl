//
//  PMHeaderView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class PMHeaderView: UIView {
    let backButton: UIButton = {
        $0.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        $0.tintColor = AppColors.primary
        $0.contentEdgeInsets = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        return $0
    }(UIButton(type: .system))

    private let titleLabel: UILabel = {
        $0.text = "Payment Method"
        $0.font = .systemFont(ofSize: 20, weight: .semibold)
        $0.textColor = AppColors.primary
        return $0
    }(UILabel())
    
    func setTitle(_ t: String) { titleLabel.text = t }

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = AppColors.bg

        addSubview(backButton)
        addSubview(titleLabel)

        backButton.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(8)
            make.bottom.equalToSuperview()
            make.size.equalTo(CGSize(width: 44, height: 44))
        }

        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
        }
    }

    required init?(coder: NSCoder) { fatalError() }
}
