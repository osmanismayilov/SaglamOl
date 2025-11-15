//
//  DoctorCardView.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 22.10.25.
//

import UIKit
import SnapKit

protocol DoctorCardViewDelegate: AnyObject {
    func doctorCardViewDidTapInfo(_ view: DoctorCardView)
}

final class DoctorCardView: UIView {

    weak var delegate: DoctorCardViewDelegate?

    private let container = UIView()
    private let photoView = UIImageView()
    private let nameLabel = UILabel()
    private let specializationLabel = UILabel()
    private let infoButton = UIButton(type: .system)

    func configure(with vm: DoctorViewModel) {
            nameLabel.text = vm.displayName
            specializationLabel.text = vm.displaySpecialization
            photoView.image = vm.displayImage

            if let url = vm.avatarURL {
                ImageLoader.shared.load(url) { [weak self] img in
                    guard let self = self else { return }
                    if let img = img { self.photoView.image = img }
                }
            }
        }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setupUI() {
        container.backgroundColor = UIColor(red: 0.90, green: 0.94, blue: 1.00, alpha: 1.0)
        container.layer.cornerRadius = 24
        addSubview(container)

        photoView.contentMode = .scaleAspectFill
        photoView.clipsToBounds = true
        photoView.layer.cornerRadius = 60
        container.addSubview(photoView)

        nameLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        nameLabel.textColor = UIColor.systemBlue
        nameLabel.numberOfLines = 2
        container.addSubview(nameLabel)

        specializationLabel.font = .systemFont(ofSize: 16, weight: .regular)
        specializationLabel.textColor = UIColor.black
        specializationLabel.numberOfLines = 1
        container.addSubview(specializationLabel)

        infoButton.setTitle("Info", for: .normal)
        infoButton.setTitleColor(.white, for: .normal)
        infoButton.backgroundColor = .systemBlue
        infoButton.layer.cornerRadius = 18
        infoButton.contentEdgeInsets = UIEdgeInsets(top: 8, left: 18, bottom: 8, right: 18)
        infoButton.addTarget(self, action: #selector(infoTapped), for: .touchUpInside)
        container.addSubview(infoButton)
    }

    private func setupConstraints() {
        container.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.greaterThanOrEqualTo(180)
        }

        photoView.snp.makeConstraints { make in
            make.left.equalTo(container).offset(20)
            make.centerY.equalTo(container)
            make.width.height.equalTo(120)
        }

        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(container).offset(28)
            make.left.equalTo(photoView.snp.right).offset(16)
            make.right.equalTo(container).inset(20)
        }

        specializationLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(8)
            make.left.equalTo(nameLabel)
            make.right.lessThanOrEqualTo(container).inset(20)
        }

        infoButton.snp.makeConstraints { make in
            make.left.equalTo(nameLabel)
            make.bottom.equalTo(container).inset(24)
            make.height.equalTo(36)
            make.width.greaterThanOrEqualTo(84)
        }
    }

    @objc private func infoTapped() {
        delegate?.doctorCardViewDidTapInfo(self)
    }
}
