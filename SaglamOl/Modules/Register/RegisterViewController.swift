//
//  ViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 01.10.25.
//

import UIKit
import SnapKit

final class RegisterViewController: UIViewController {

    private let viewModel: RegisterViewModeling

    private let headerStackView: UIStackView = {
        $0.axis = .vertical
        $0.spacing = 20
        $0.alignment = .fill
        $0.distribution = .fill
        return $0
    }(UIStackView())

    private let imageView: UIImageView = {
        $0.contentMode = .scaleAspectFit
        return $0
    }(UIImageView(image: UIImage(named: "register_icon")))

    private let titleLabel: UILabel = {
        $0.text = "Sağlam Ol"
        $0.font = UIFont.boldSystemFont(ofSize: 32)
        $0.textAlignment = .center
        $0.textColor = .background
        return $0
    }(UILabel())

    private let bottomStackView: UIStackView = {
        $0.axis = .vertical
        $0.spacing = 20
        $0.alignment = .fill
        $0.distribution = .fillEqually
        return $0
    }(UIStackView())

    private let loginButton: UIButton = {
        $0.setTitle("Log In", for: .normal)
        $0.setTitleColor(.white, for: .normal)
        $0.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        $0.backgroundColor = .background
        $0.layer.cornerRadius = 30
        return $0
    }(UIButton(type: .system))

    private let signUpButton: UIButton = {
        $0.setTitle("Sign Up", for: .normal)
        $0.setTitleColor(.background, for: .normal)
        $0.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        $0.backgroundColor = .backgroundColorSignup
        $0.layer.cornerRadius = 30
        $0.layer.borderWidth = 1
        $0.layer.borderColor = UIColor.black.cgColor
        return $0
    }(UIButton(type: .system))

    init(viewModel: RegisterViewModeling = RegisterViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupConstraints()
        bindViewModel()
        setupInteractions()
    }

    private func bindViewModel() {
        viewModel.onOpenLogin = { [weak self] in
            self?.navigationController?.pushViewController(LoginViewController(), animated: true)
        }
        viewModel.onOpenSignUp = { [weak self] in
            self?.navigationController?.pushViewController(SignUpViewController(), animated: true)
        }
    }

    private func setupInteractions() {
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
    }

    @objc private func loginTapped() { viewModel.loginTapped() }
    @objc private func signUpTapped() { viewModel.signUpTapped() }

    private func setupUI() {
        [headerStackView, bottomStackView].forEach { view.addSubview($0) }
        [imageView, titleLabel].forEach { headerStackView.addArrangedSubview($0) }
        [loginButton, signUpButton].forEach { bottomStackView.addArrangedSubview($0) }
    }

    private func setupConstraints() {
        headerStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(200)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(12)
        }
        imageView.snp.makeConstraints { make in
            make.width.height.equalTo(138)
        }
        bottomStackView.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(80)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(80)
            make.height.equalTo(150)
        }
    }
}
