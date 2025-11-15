//
//  HelpViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 14.11.25.
//

import UIKit
import SnapKit

final class HelpViewController: UIViewController {

    private let headerView = UIView()
    private let backButton = UIButton(type: .system)
    private let titleLabel = UILabel()

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let textLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupHeader()
        setupBody()
    }

    private func setupHeader() {
        headerView.backgroundColor = .systemBackground

        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .systemBlue
        backButton.addTarget(self, action: #selector(close), for: .touchUpInside)

        titleLabel.text = "Help"
        titleLabel.font = .systemFont(ofSize: 24, weight: .bold)
        titleLabel.textAlignment = .center

        view.addSubview(headerView)
        headerView.addSubview(backButton)
        headerView.addSubview(titleLabel)

        headerView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(56)
        }
        backButton.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.size.equalTo(32)
        }
        titleLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }

    private func setupBody() {
        textLabel.numberOfLines = 0
        textLabel.font = .systemFont(ofSize: 16)
        textLabel.textColor = .label
        textLabel.text = """
        Need help?

        • To book a doctor:
          1. Go to Home
          2. Choose a doctor
          3. Select day and time in the appointment card
          4. Write a note if you want and press return on keyboard

        • To edit your profile:
          Profile → Profile menu → change fields → Update Profile.

        • To change your avatar:
          Tap on avatar image in Profile or Edit Profile.

        If you still have problems, you can contact us:
        • Email: support@saglamol.app
        • Phone: +994 XX XXX XX XX
        """

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(textLabel)

        scrollView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(scrollView.snp.width)
        }
        textLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().inset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.bottom.equalToSuperview().inset(20)
        }
    }

    @objc private func close() {
        navigationController?.popViewController(animated: true)
    }
}
