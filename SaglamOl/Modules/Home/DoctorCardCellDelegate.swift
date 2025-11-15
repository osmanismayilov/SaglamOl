//
//  DoctorListCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

protocol DoctorCardCellDelegate: AnyObject {
    func doctorCellDidTapLike(_ cell: DoctorListCell)
    func doctorCellDidTapQuestion(_ cell: DoctorListCell)
}

enum DoctorCellMode {
    case normal
    case infoOnly
}

final class DoctorListCell: UITableViewCell {
    static let reuseID = "DoctorListCell"
    weak var actionDelegate: DoctorCardCellDelegate?

    private var mode: DoctorCellMode = .normal

    private let outerCard: UIView = {
        $0.backgroundColor = UIColor(red: 0.86, green: 0.89, blue: 1.0, alpha: 1.0)
        $0.layer.cornerRadius = 28
        $0.layer.shadowColor = UIColor.black.withAlphaComponent(0.08).cgColor
        $0.layer.shadowOpacity = 1
        $0.layer.shadowRadius = 8
        $0.layer.shadowOffset = .init(width: 0, height: 2)
        return $0
    }(UIView())

    private let avatarView: UIImageView = {
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.backgroundColor = .systemGray5
        return $0
    }(UIImageView())

    private let rightColumn = UIStackView()

    private let bubble: UIView = {
        $0.backgroundColor = .white
        $0.layer.cornerRadius = 20
        $0.layer.masksToBounds = true
        return $0
    }(UIView())
    private let nameLabel: UILabel = {
        $0.font = .systemFont(ofSize: 16, weight: .bold)
        $0.textColor = .systemBlue
        $0.numberOfLines = 1
        $0.lineBreakMode = .byTruncatingTail
        $0.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return $0
    }(UILabel())
    private let specLabel: UILabel = {
        $0.font = .systemFont(ofSize: 10, weight: .regular)
        $0.textColor = .label
        $0.numberOfLines = 1
        $0.lineBreakMode = .byTruncatingTail
        $0.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return $0
    }(UILabel())

    private var currentAvatarURL: String?
    private let bottomBar = UIStackView()
    private let chipsRow = UIStackView()
    private let ratingChip = ChipView(icon: UIImage(systemName: "star.fill")!)
    private let reviewsChip = ChipView(icon: UIImage(systemName: "text.bubble.fill")!)
    private let spacer = UIView()
    private let questionBtn = CircleButton(size: 32, systemName: "questionmark")
    private let likeBtn     = CircleButton(size: 32, systemName: "heart")

    private let infoButton: UIButton = {
        $0.setTitle("Info", for: .normal)
        $0.setTitleColor(.white, for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        $0.backgroundColor = .systemBlue
        $0.layer.cornerRadius = 18
        $0.contentEdgeInsets = UIEdgeInsets(top: 8, left: 18, bottom: 8, right: 18)
        $0.isHidden = true
        return $0
    }(UIButton(type: .system))

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    required init?(coder: NSCoder) { super.init(coder: coder); setup() }

    private func setup() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        contentView.addSubview(outerCard)
        outerCard.addSubview(avatarView)
        outerCard.addSubview(rightColumn)

        bubble.addSubview(nameLabel)
        bubble.addSubview(specLabel)

        chipsRow.axis = .horizontal
        chipsRow.alignment = .center
        chipsRow.spacing = 8
        chipsRow.addArrangedSubview(ratingChip)
        chipsRow.addArrangedSubview(reviewsChip)

        bottomBar.axis = .horizontal
        bottomBar.alignment = .center
        bottomBar.spacing = 8
        bottomBar.addArrangedSubview(chipsRow)
        bottomBar.addArrangedSubview(spacer)
        bottomBar.addArrangedSubview(questionBtn)
        bottomBar.addArrangedSubview(likeBtn)
        bottomBar.addArrangedSubview(infoButton)

        rightColumn.axis = .vertical
        rightColumn.alignment = .fill
        rightColumn.spacing = 8
        rightColumn.addArrangedSubview(bubble)
        rightColumn.addArrangedSubview(bottomBar)

        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)
        spacer.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        questionBtn.setContentHuggingPriority(.required, for: .horizontal)
        likeBtn.setContentHuggingPriority(.required, for: .horizontal)
        chipsRow.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        infoButton.setContentHuggingPriority(.required, for: .horizontal)

        nameLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        specLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        outerCard.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 14, bottom: 8, right: 14))
        }

        avatarView.snp.makeConstraints { make in
            make.leading.equalTo(outerCard).inset(16)
            make.centerY.equalTo(outerCard)
            make.size.equalTo(66)
        }

        rightColumn.snp.makeConstraints { make in
            make.top.equalTo(outerCard).inset(12)
            make.bottom.equalTo(outerCard).inset(12)
            make.leading.equalTo(avatarView.snp.trailing).offset(14)
            make.trailing.equalTo(outerCard).inset(14)
        }

        bubble.snp.makeConstraints { _ in }
        nameLabel.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview().inset(14)
        }
        specLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(2)
            make.leading.trailing.equalTo(nameLabel)
            make.bottom.equalToSuperview().inset(10)
        }

        questionBtn.addTarget(self, action: #selector(onQuestion), for: .touchUpInside)
        likeBtn.addTarget(self, action: #selector(onLike), for: .touchUpInside)
        infoButton.addTarget(self, action: #selector(onInfoTapped), for: .touchUpInside)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        avatarView.layer.cornerRadius = avatarView.bounds.width / 2
    }

    func configure(with vm: DoctorCardViewModel, mode: DoctorCellMode = .normal) {
        self.mode = mode
        nameLabel.text = vm.name
        specLabel.text = vm.specialty
        ratingChip.setText(vm.ratingText)
        reviewsChip.setText(vm.reviewsText)
        likeBtn.isSelected = vm.isFavorite
        likeBtn.updateHeart(isFav: vm.isFavorite)
        avatarView.image = vm.avatar ?? UIImage(named: "doctor_placeholder")
        if let urlString = vm.avatarURL {
            currentAvatarURL = urlString
            ImageLoader.shared.load(urlString) { [weak self] image in
                guard let self = self else { return }
                guard self.currentAvatarURL == urlString else { return }
                self.avatarView.image = image ?? UIImage(named: "doctor_placeholder")
            }
        } else {
            currentAvatarURL = nil
        }

        switch mode {
        case .normal:
            chipsRow.isHidden = false
            questionBtn.isHidden = false
            likeBtn.isHidden = false
            infoButton.isHidden = true
        case .infoOnly:
            chipsRow.isHidden = true
            questionBtn.isHidden = true
            likeBtn.isHidden = true
            infoButton.isHidden = false
        }
    }

    func setSelectedCard(_ selected: Bool) {
        outerCard.layer.borderWidth = selected ? 2 : 0
        outerCard.layer.borderColor = selected ? UIColor.systemBlue.cgColor : UIColor.clear.cgColor
        outerCard.backgroundColor = selected
        ? UIColor(red: 0.80, green: 0.87, blue: 1.0, alpha: 1.0)
        : UIColor(red: 0.86, green: 0.89, blue: 1.0, alpha: 1.0)
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        likeBtn.isSelected = false
        likeBtn.updateHeart(isFav: false)
        avatarView.image = UIImage(named: "doctor_placeholder")
        currentAvatarURL = nil
        setSelectedCard(false)
        chipsRow.isHidden = false
        questionBtn.isHidden = false
        likeBtn.isHidden = false
        infoButton.isHidden = true
        mode = .normal
    }

    @objc private func onQuestion() { actionDelegate?.doctorCellDidTapQuestion(self) }
    @objc private func onLike() {
        likeBtn.isSelected.toggle()
        likeBtn.updateHeart(isFav: likeBtn.isSelected)
        actionDelegate?.doctorCellDidTapLike(self)
    }
    @objc private func onInfoTapped() { actionDelegate?.doctorCellDidTapQuestion(self) }
}

private final class ChipView: UIView {
    private let iconView = UIImageView()
    private let label = UILabel()
    private let stack = UIStackView()

    init(icon: UIImage) { super.init(frame: .zero); setup(icon: icon) }
    required init?(coder: NSCoder) { super.init(coder: coder); setup(icon: UIImage(systemName: "star.fill")!) }

    private func setup(icon: UIImage) {
        backgroundColor = .white
        layer.cornerRadius = 16
        layer.masksToBounds = true

        iconView.image = icon
        iconView.tintColor = .systemBlue
        iconView.contentMode = .scaleAspectFit

        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .systemBlue

        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 6
        addSubview(stack)
        stack.addArrangedSubview(iconView)
        stack.addArrangedSubview(label)

        stack.snp.makeConstraints { $0.edges.equalToSuperview().inset(UIEdgeInsets(top: 6, left: 12, bottom: 6, right: 12)) }
        iconView.snp.makeConstraints { $0.size.equalTo(18) }
    }

    func setText(_ text: String) { label.text = text }
}

private final class CircleButton: UIButton {
    private let fixed: CGFloat
    init(size: CGFloat, systemName: String) {
        self.fixed = size
        super.init(frame: .zero)
        setup(systemName: systemName)
    }
    required init?(coder: NSCoder) { self.fixed = 40; super.init(coder: coder); setup(systemName: "questionmark") }

    private func setup(systemName: String) {
        backgroundColor = .white
        layer.cornerRadius = fixed/2
        clipsToBounds = true
        tintColor = .systemBlue

        setImage(UIImage(systemName: systemName), for: .normal)
        if systemName == "heart" {
            setImage(UIImage(systemName: "heart"), for: .normal)
            setImage(UIImage(systemName: "heart.fill"), for: .selected)
        }
        snp.makeConstraints { $0.size.equalTo(fixed) }
        imageView?.contentMode = .scaleAspectFit
    }

    func updateHeart(isFav: Bool) {
        isSelected = isFav
        setImage(UIImage(systemName: isFav ? "heart.fill" : "heart"), for: .normal)
    }
}

