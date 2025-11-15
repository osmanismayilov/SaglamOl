//
//  ToDoCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 28.10.25.
//

import UIKit
import SnapKit

final class ToDoCell: UITableViewCell {
    private let titleLabel = UILabel()
    private let subLabel = UILabel()
    private let doneButton = UIButton(type: .system)

    var onToggle: (() -> Void)?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        selectionStyle = .none
        setupUI()
    }

    private func setupUI() {
        let v = UIStackView(arrangedSubviews: [titleLabel, subLabel])
        v.axis = .vertical
        v.spacing = 2

        contentView.addSubview(v)
        contentView.addSubview(doneButton)

        v.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.trailing.equalTo(doneButton.snp.leading).offset(-8)
            make.top.bottom.equalToSuperview().inset(12)
        }

        doneButton.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(30)
        }

        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        subLabel.font = .systemFont(ofSize: 12)
        subLabel.textColor = .secondaryLabel

        doneButton.setImage(UIImage(systemName: "checkmark.circle"), for: .normal)
        doneButton.tintColor = .systemBlue
        doneButton.addTarget(self, action: #selector(tapped), for: .touchUpInside)
    }

    func configure(with item: ToDoItem) {
        let tf = DateFormatter()
        tf.dateFormat = "HH:mm"
        let timeText = tf.string(from: item.time)

        let upcomingTitle = "\(timeText) — \(item.doctorName)"
        let doneTitle = item.doctorName

        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd, EEE"
        let dateText = df.string(from: item.date)

        subLabel.text = item.note.isEmpty
            ? dateText
            : "\(dateText)  •  \(item.note)"

        if item.isDone {
            let attr = NSMutableAttributedString(string: doneTitle)
            attr.addAttribute(.strikethroughStyle,
                              value: 1,
                              range: NSRange(location: 0, length: attr.length))
            titleLabel.attributedText = attr

            subLabel.textColor = .tertiaryLabel
            doneButton.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
        } else {
            titleLabel.attributedText = nil
            titleLabel.text = upcomingTitle

            subLabel.textColor = .secondaryLabel
            doneButton.setImage(UIImage(systemName: "checkmark.circle"), for: .normal)
        }
    }

    @objc private func tapped() {
        onToggle?()
    }
}

