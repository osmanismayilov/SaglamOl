//
//  HeaderTableViewCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

protocol HeaderTableViewCellDelegate: AnyObject {
    func headerCellDidTapNotifications(_ cell: HeaderTableViewCell)
    func headerCellDidTapSettings(_ cell: HeaderTableViewCell)
    func headerCellDidTapSearch(_ cell: HeaderTableViewCell, query: String?)
    func headerCellDidTapDoctors(_ cell: HeaderTableViewCell)
    func headerCellDidTapFavorites(_ cell: HeaderTableViewCell)
}

final class HeaderTableViewCell: UITableViewCell {

    weak var delegate: HeaderTableViewCellDelegate?

    private let cardView: UIView = {
        $0.backgroundColor = .white
        $0.layer.cornerRadius = 16
        $0.layer.masksToBounds = true
        return $0
    }(UIView())

    private let headerStackView: UIStackView = {
        $0.axis = .vertical
        $0.spacing = 26
        $0.distribution = .equalSpacing
        $0.alignment = .fill
        return $0
    }(UIStackView())

    private let firstStackView: UIStackView = {
        $0.axis = .horizontal
        $0.spacing = 8
        $0.alignment = .fill
        $0.distribution = .equalSpacing
        return $0
    }(UIStackView())

    private let personStackView: UIStackView = {
        $0.axis = .horizontal
        $0.spacing = 8
        return $0
    }(UIStackView())

    private let personImage: UIImageView = {
        $0.contentMode = .scaleAspectFit
        $0.clipsToBounds = true
        return $0
    }(UIImageView(image: UIImage(systemName: "person.circle.fill")))

    private let personName: UILabel = {
        $0.text = "Welcome"
        $0.font = .boldSystemFont(ofSize: 14)
        $0.textAlignment = .left
        $0.textColor = .black
        return $0
    }(UILabel())

    private let rightIconStackView: UIStackView = {
        $0.axis = .horizontal
        $0.distribution = .equalSpacing
        $0.alignment = .fill
        $0.spacing = 12
        return $0
    }(UIStackView())

    private let notificationImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup
        $0.layer.cornerRadius = 12
        $0.contentMode = .center
        $0.isUserInteractionEnabled = true
        return $0
    }(UIImageView(image: UIImage(named: "notification_icon")))

    private let settingImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup
        $0.layer.cornerRadius = 12
        $0.contentMode = .center
        $0.isUserInteractionEnabled = true
        return $0
    }(UIImageView(image: UIImage(named: "setting_icon")))

    private let secondStackView: UIStackView = {
        $0.axis = .horizontal
        $0.spacing = 16
        return $0
    }(UIStackView())

    private let doctorStackView: UIStackView = {
        $0.axis = .vertical
        $0.isUserInteractionEnabled = true
        $0.spacing = 4
        return $0
    }(UIStackView())

    private let doctorImageView: UIImageView = {
        $0.backgroundColor = .white
        $0.contentMode = .center
        return $0
    }(UIImageView(image: UIImage(named: "doctor_icon")))

    private let doctorLabel: UILabel = {
        $0.text = "Doctor"
        $0.font = .boldSystemFont(ofSize: 12)
        $0.textAlignment = .center
        $0.textColor = .textField
        return $0
    }(UILabel())

    private let favoriteStackView: UIStackView = {
        $0.axis = .vertical
        $0.isUserInteractionEnabled = true
        $0.spacing = 4
        return $0
    }(UIStackView())

    private let favoriteImageView: UIImageView = {
        $0.backgroundColor = .white
        $0.contentMode = .center
        return $0
    }(UIImageView(image: UIImage(named: "favorite_icon")))

    private let favoriteLabel: UILabel = {
        $0.text = "Favorite"
        $0.font = .boldSystemFont(ofSize: 12)
        $0.textAlignment = .center
        $0.textColor = .textField
        return $0
    }(UILabel())

    private let searchView: UIView = {
        $0.backgroundColor = .backgroundColorTextField
        return $0
    }(UIView())

    private let searchTextField: UITextField = {
        $0.placeholder = "Search"
        $0.font = .systemFont(ofSize: 12)
        $0.textColor = .background
        return $0
    }(UITextField())

    private let filterImageView: UIImageView = {
        $0.tintColor = .white
        return $0
    }(UIImageView(image: .filterIcon))

    private let searchImageView: UIImageView = {
        $0.tintColor = .white
        $0.isUserInteractionEnabled = true
        return $0
    }(UIImageView(image: .searchIcon))

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        isOpaque = false
        if #available(iOS 14.0, *) { backgroundConfiguration = .clear() }

        selectionStyle = .none
        setupUI()
        setupConstraints()
        wire()
    }

    required init?(coder: NSCoder) { super.init(coder: coder) }

    override func layoutSubviews() {
        super.layoutSubviews()
        personImage.layer.cornerRadius = 20
    }

    func configure(name: String?, avatar: UIImage? = nil) {
        if let name, !name.isEmpty {
            personName.text = name
        } else {
            personName.text = "Welcome"
        }

        if let avatar {
            personImage.image = avatar
        } else {
            personImage.image = UIImage(systemName: "person.circle.fill")
        }
    }

    private func setupUI() {
        contentView.addSubview(cardView)
        cardView.addSubview(headerStackView)
        [firstStackView, secondStackView].forEach { headerStackView.addArrangedSubview($0) }
        [personStackView, rightIconStackView].forEach { firstStackView.addArrangedSubview($0) }
        [personImage, personName].forEach { personStackView.addArrangedSubview($0) }
        [notificationImageView, settingImageView].forEach { rightIconStackView.addArrangedSubview($0) }
        [doctorStackView, favoriteStackView, searchView].forEach { secondStackView.addArrangedSubview($0) }
        [doctorImageView, doctorLabel].forEach { doctorStackView.addArrangedSubview($0) }
        [favoriteImageView, favoriteLabel].forEach { favoriteStackView.addArrangedSubview($0) }
        [filterImageView, searchTextField, searchImageView].forEach { searchView.addSubview($0) }
    }

    private func setupConstraints() {
        contentView.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(2)
        }
        cardView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        headerStackView.snp.makeConstraints { make in
            make.edges.equalTo(cardView).inset(12)
        }
        personImage.snp.makeConstraints { $0.size.equalTo(40) }
        notificationImageView.snp.makeConstraints { $0.size.equalTo(26) }
        settingImageView.snp.makeConstraints { $0.size.equalTo(26) }
        doctorImageView.snp.makeConstraints { $0.size.equalTo(16) }
        favoriteImageView.snp.makeConstraints { $0.size.equalTo(16) }
        searchView.snp.makeConstraints { $0.height.equalTo(36) }
        filterImageView.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
            make.size.equalTo(26)
        }
        searchImageView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
            make.size.equalTo(22)
        }
        searchTextField.snp.makeConstraints { make in
            make.leading.equalTo(filterImageView.snp.trailing).offset(8)
            make.trailing.equalTo(searchImageView.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
        }
        doctorStackView.snp.makeConstraints { $0.width.equalTo(64) }
        favoriteStackView.snp.makeConstraints { $0.width.equalTo(64) }
    }

    private func wire() {
        notificationImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(notifTapped)))
        settingImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(settingsTapped)))
        searchImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(searchTapped)))
        searchTextField.addTarget(self, action: #selector(searchEditingDidEndOnExit), for: .editingDidEndOnExit)
        doctorStackView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(doctorTapped)))

        favoriteStackView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(favoritesTapped)))
    }

    @objc private func notifTapped() { delegate?.headerCellDidTapNotifications(self) }
    @objc private func settingsTapped() { delegate?.headerCellDidTapSettings(self) }
    @objc private func searchTapped() { delegate?.headerCellDidTapSearch(self, query: searchTextField.text) }
    @objc private func searchEditingDidEndOnExit() { delegate?.headerCellDidTapSearch(self, query: searchTextField.text) }
    @objc private func doctorTapped() { delegate?.headerCellDidTapDoctors(self) }

    @objc private func favoritesTapped() { delegate?.headerCellDidTapFavorites(self) }
}

