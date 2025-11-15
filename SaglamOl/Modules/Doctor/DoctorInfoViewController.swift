//
//  DoctorInfoViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 22.10.25.
//

import UIKit
import SnapKit

final class DoctorInfoViewController: UIViewController {
    
    private let viewModel: DoctorInfoViewModel
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let backButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    private let card = UIView()
    private let avatarView = UIImageView()
    private let expPill = UIView()
    private let expIcon = UIImageView()
    private let expLabel = UILabel()
    private let focusBubble = UIView()
    private let focusTitleLabel = UILabel()
    private let focusBodyLabel = UILabel()
    private let nameBadge = UIView()
    private let nameLabel = UILabel()
    private let specLabel = UILabel()
    
    private func makeSection(title: String, body: String) -> UIView {
        let container = UIView()
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 22, weight: .semibold)
        titleLabel.textColor = .systemBlue
        
        let bodyLabel = UILabel()
        bodyLabel.text = body
        bodyLabel.numberOfLines = 0
        bodyLabel.font = .systemFont(ofSize: 16)
        bodyLabel.textColor = .black
        
        container.addSubview(titleLabel)
        container.addSubview(bodyLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
        }
        bodyLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.left.right.bottom.equalToSuperview()
        }
        return container
    }
    
    init(viewModel: DoctorInfoViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        layoutUI()
        bind()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.contentInset.bottom = 88
        scrollView.scrollIndicatorInsets.bottom = 88
        
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .systemBlue
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        
        titleLabel.font = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = .systemBlue
        titleLabel.textAlignment = .center
        
        contentView.addSubview(backButton)
        contentView.addSubview(titleLabel)
        
        card.backgroundColor = UIColor(red: 0.90, green: 0.94, blue: 1.00, alpha: 1.0)
        card.layer.cornerRadius = 28
        contentView.addSubview(card)
        
        avatarView.contentMode = .scaleAspectFill
        avatarView.clipsToBounds = true
        card.addSubview(avatarView)
        
        expPill.backgroundColor = UIColor.systemBlue
        expPill.layer.cornerRadius = 22
        card.addSubview(expPill)
        
        expIcon.image = UIImage(systemName: "brain.head.profile")
        expIcon.tintColor = .white
        expIcon.contentMode = .scaleAspectFit
        expPill.addSubview(expIcon)
        
        expLabel.numberOfLines = 2
        expLabel.textColor = .white
        expLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        expPill.addSubview(expLabel)
        
        focusBubble.backgroundColor = UIColor(red: 0.36, green: 0.56, blue: 1.0, alpha: 1.0)
        focusBubble.layer.cornerRadius = 22
        card.addSubview(focusBubble)
        
        focusTitleLabel.text = "Focus:"
        focusTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        focusTitleLabel.textColor = .white
        
        focusBodyLabel.numberOfLines = 0
        focusBodyLabel.font = .systemFont(ofSize: 15)
        focusBodyLabel.textColor = .white
        
        focusBubble.addSubview(focusTitleLabel)
        focusBubble.addSubview(focusBodyLabel)
        
        nameBadge.backgroundColor = .white
        nameBadge.layer.cornerRadius = 20
        card.addSubview(nameBadge)
        
        nameLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        nameLabel.textColor = .systemBlue
        nameLabel.textAlignment = .center
        
        specLabel.font = .systemFont(ofSize: 15)
        specLabel.textColor = .darkText
        specLabel.textAlignment = .center
        
        nameBadge.addSubview(nameLabel)
        nameBadge.addSubview(specLabel)
    }
    
    private func layoutUI() {
        scrollView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(scrollView.snp.width)
        }
        
        backButton.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(8)
            make.left.equalToSuperview().offset(16)
            make.width.height.equalTo(32)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
        }
        
        card.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(24)
            make.left.right.equalToSuperview().inset(20)
        }
        
        avatarView.snp.makeConstraints { make in
            make.top.equalTo(card).offset(24)
            make.left.equalTo(card).offset(24)
            make.width.height.equalTo(150)
        }
        avatarView.layoutIfNeeded()
        avatarView.layer.cornerRadius = 75
        
        expPill.snp.makeConstraints { make in
            make.top.equalTo(card).offset(24)
            make.left.equalTo(avatarView.snp.right).offset(16)
            make.right.lessThanOrEqualTo(card).inset(16)
            make.height.equalTo(44)
        }
        expIcon.snp.makeConstraints { make in
            make.left.equalTo(expPill).offset(12)
            make.centerY.equalTo(expPill)
            make.width.height.equalTo(22)
        }
        expLabel.snp.makeConstraints { make in
            make.left.equalTo(expIcon.snp.right).offset(8)
            make.right.equalTo(expPill).inset(12)
            make.centerY.equalTo(expPill)
        }
        
        focusBubble.snp.makeConstraints { make in
            make.top.equalTo(expPill.snp.bottom).offset(12)
            make.left.equalTo(avatarView.snp.right).offset(16)
            make.right.equalTo(card).inset(16)
        }
        focusTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(focusBubble).offset(14)
            make.left.equalTo(focusBubble).offset(16)
            make.right.lessThanOrEqualTo(focusBubble).inset(16)
        }
        focusBodyLabel.snp.makeConstraints { make in
            make.top.equalTo(focusTitleLabel.snp.bottom).offset(4)
            make.left.equalTo(focusBubble).offset(16)
            make.right.equalTo(focusBubble).inset(16)
            make.bottom.equalTo(focusBubble).inset(14)
        }
        
        nameBadge.snp.makeConstraints { make in
            make.top.equalTo(avatarView.snp.bottom).offset(18)
            make.left.equalTo(card).offset(24)
            make.right.equalTo(card).inset(24)
            make.bottom.equalTo(card).inset(24)
        }
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(nameBadge).offset(12)
            make.left.right.equalTo(nameBadge).inset(16)
        }
        specLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(4)
            make.left.right.equalTo(nameBadge).inset(16)
            make.bottom.equalTo(nameBadge).inset(12)
        }
        
        let profile = makeSection(title: viewModel.profileTitle, body: viewModel.profileBody)
        let career  = makeSection(title: viewModel.careerTitle, body: viewModel.careerBody)
        let highlight = makeSection(title: viewModel.highlightsTitle, body: viewModel.highlightsBody)
        
        [profile, career, highlight].forEach { contentView.addSubview($0) }
        
        profile.snp.makeConstraints { make in
            make.top.equalTo(card.snp.bottom).offset(28)
            make.left.right.equalToSuperview().inset(20)
        }
        career.snp.makeConstraints { make in
            make.top.equalTo(profile.snp.bottom).offset(28)
            make.left.right.equalTo(profile)
        }
        highlight.snp.makeConstraints { make in
            make.top.equalTo(career.snp.bottom).offset(28)
            make.left.right.equalTo(profile)
            make.bottom.equalToSuperview().inset(28)
        }
    }
    
    private func bind() {
        titleLabel.text = viewModel.titleText
        avatarView.image = viewModel.doctorImage
        
        if let url = viewModel.doctorImageURL {
            ImageLoader.shared.load(url) { [weak self] img in
                guard let self = self else { return }
                if let img = img { self.avatarView.image = img }
            }
        }
        
        expLabel.text = viewModel.yearsExperienceText
        focusBodyLabel.text = viewModel.focusText
        nameLabel.text = viewModel.nameText
        specLabel.text = viewModel.specializationText
    }
    
    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }
}

