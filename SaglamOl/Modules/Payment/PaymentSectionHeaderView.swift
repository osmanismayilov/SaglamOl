//
//  PaymentSectionHeaderView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class PaymentSectionHeaderView: UIView {
    private let label = UILabel()

    init(title: String) {
        super.init(frame: .zero)
        label.text = title
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = AppColors.text
        addSubview(label)
        label.snp.makeConstraints { $0.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 16, bottom: 6, right: 16)) }
    }

    required init?(coder: NSCoder) { fatalError() }
}
