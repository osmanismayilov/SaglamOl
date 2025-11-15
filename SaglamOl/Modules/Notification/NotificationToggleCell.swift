//
//  NotificationToggleCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

protocol NotificationToggleCellDelegate: AnyObject {
    func toggleCell(_ cell: NotificationToggleCell, didChange value: Bool)
}

final class NotificationToggleCell: UITableViewCell {
    static let reuseID = "NotificationToggleCell"
    weak var delegate: NotificationToggleCellDelegate?

    private let titleLabel: UILabel = {
        $0.font = .systemFont(ofSize: 20, weight: .semibold)
        $0.textColor = .label
        return $0
    }(UILabel())

    let toggle: UISwitch = {
        $0.onTintColor = .systemBlue
        return $0
    }(UISwitch())

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none

        contentView.addSubview(titleLabel)
        contentView.addSubview(toggle)

        titleLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(20)
            make.centerY.equalToSuperview()
        }
        toggle.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(20)
            make.centerY.equalToSuperview()
        }

        toggle.addTarget(self, action: #selector(changed), for: .valueChanged)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func configure(title: String, isOn: Bool) {
        titleLabel.text = title
        toggle.isOn = isOn
    }

    @objc private func changed() {
        delegate?.toggleCell(self, didChange: toggle.isOn)
    }
}

