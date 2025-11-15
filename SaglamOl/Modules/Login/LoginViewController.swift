//
//  LoginViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 01.10.25.
//

import UIKit
import SnapKit
import SafariServices

final class LoginViewController: UIViewController, UITextFieldDelegate {
    
    private let viewModel: LoginViewModeling
    
    private let headerLabel: UILabel = {
        $0.text = "Welcome"
        $0.textColor = .background
        $0.font = UIFont.boldSystemFont(ofSize: 24)
        $0.textAlignment = .left
        return $0
    }(UILabel())
    
    private let usernameStackView: UIStackView = {
        $0.axis = .vertical
        $0.spacing = 12
        $0.alignment = .fill
        $0.distribution = .fill
        return $0
    }(UIStackView())
    
    private let usernameLabel: UILabel = {
        $0.text = "Email or Mobile Number"
        $0.textColor = .black
        $0.font = UIFont.boldSystemFont(ofSize: 20)
        $0.textAlignment = .left
        return $0
    }(UILabel())
    
    private let usernameView: UIView = {
        $0.backgroundColor = .backgroundColorTextField
        $0.layer.cornerRadius = 12
        return $0
    }(UIView())
    
    private let usernameTextField: UITextField = {
        $0.placeholder = "example@example.com"
        $0.textColor = .textField
        $0.font = UIFont.systemFont(ofSize: 16)
        $0.keyboardType = .emailAddress
        $0.autocapitalizationType = .none
        $0.returnKeyType = .next
        return $0
    }(UITextField())
    
    private let passwordField = LabeledSecureField(title: "Password",
                                                   placeholder: "*************")
    
    private let forgetPasswordButton: UIButton = {
        $0.setTitle("Forgot password?", for: .normal)
        $0.setTitleColor(.link, for: .normal)
        return $0
    }(UIButton(type: .system))
    
    private let loginButton: UIButton = {
        $0.setTitle("Log In", for: .normal)
        $0.setTitleColor(.white, for: .normal)
        $0.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        $0.backgroundColor = .background
        $0.layer.cornerRadius = 30
        $0.isEnabled = false
        $0.alpha = 0.5
        return $0
    }(UIButton(type: .system))
    
    private let withLoginLabel: UILabel = {
        $0.text = "or sign up with"
        $0.textColor = .black
        $0.font = UIFont.systemFont(ofSize: 12)
        $0.textAlignment = .center
        return $0
    }(UILabel())
    
    private let socialMediaStackView: UIStackView = {
        $0.axis = .horizontal
        $0.distribution = .fill
        $0.alignment = .fill
        $0.spacing = 12
        return $0
    }(UIStackView())
    
    private let googleImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup
        $0.layer.cornerRadius = 20
        $0.contentMode = .center
        $0.isUserInteractionEnabled = true   // 🔹 klik üçün
        return $0
    }(UIImageView(image: UIImage(named: "google_icon")))
    
    private let facebookImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup
        $0.layer.cornerRadius = 20
        $0.contentMode = .center
        $0.isUserInteractionEnabled = true   // 🔹 klik üçün
        return $0
    }(UIImageView(image: UIImage(named: "facebook_icon")))
    
    private let signUpStackView: UIStackView = {
        $0.axis = .horizontal
        $0.distribution = .fill
        $0.alignment = .fill
        $0.spacing = 2
        return $0
    }(UIStackView())
    
    private let signUpLabel: UILabel = {
        $0.text = "Don't have an account?"
        $0.textColor = .black
        $0.font = UIFont.systemFont(ofSize: 12)
        $0.textAlignment = .center
        return $0
    }(UILabel())
    
    private let signUpButton: UIButton = {
        $0.setTitle("Sign up", for: .normal)
        $0.setTitleColor(.background, for: .normal)
        return $0
    }(UIButton(type: .system))
    
    init(viewModel: LoginViewModeling = LoginViewModel()) {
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
        viewModel.onValidationStateChange = { [weak self] isValid in
            guard let self else { return }
            self.loginButton.isEnabled = isValid
            UIView.animate(withDuration: 0.2) {
                self.loginButton.alpha = isValid ? 1.0 : 0.5
            }
        }
        viewModel.onLoading = { [weak self] isLoading in
            guard let self else { return }
            self.loginButton.isEnabled = !isLoading
            self.view.isUserInteractionEnabled = !isLoading
        }
        viewModel.onErrorMessage = { [weak self] msg in
            self?.showAlert(msg)
        }
        viewModel.onLoggedIn = { [weak self] in
            guard let self = self,
                  let window = self.view.window else { return }
            
            let mainTabBar = MainTabBarController.makeDefault()
            
            UIView.transition(with: window,
                              duration: 0.3,
                              options: .transitionCrossDissolve,
                              animations: {
                window.rootViewController = mainTabBar
            }, completion: nil)
        }
        viewModel.onRouteForgot = { [weak self] in
            // navigationController?.pushViewController(ForgotPasswordVC(), animated: true)
            self?.showAlert("Şifrəni unutmusansa, bərpa üçün email/telefonunu yoxla.")
        }
        viewModel.onRouteSignUp = { [weak self] in
            self?.navigationController?.pushViewController(SignUpViewController(), animated: true)
        }
    }
    
    private func setupInteractions() {
        usernameTextField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        passwordField.textField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        forgetPasswordButton.addTarget(self, action: #selector(forgotTapped), for: .touchUpInside)
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
        
        usernameTextField.delegate = self
        passwordField.textField.delegate  = self
        
        let googleTap = UITapGestureRecognizer(target: self, action: #selector(googleTapped))
        googleImageView.addGestureRecognizer(googleTap)
        
        let facebookTap = UITapGestureRecognizer(target: self, action: #selector(facebookTapped))
        facebookImageView.addGestureRecognizer(facebookTap)
    }
    
    @objc private func textChanged(_ sender: UITextField) {
        if sender == usernameTextField {
            viewModel.identifier = sender.text ?? ""
        } else if sender == passwordField.textField {
            viewModel.password = sender.text ?? ""
        }
    }
    
    @objc private func loginTapped() {
        view.endEditing(true)
        viewModel.loginTapped()
    }
    
    @objc private func forgotTapped() {
        viewModel.forgotTapped()
    }
    
    @objc private func signUpTapped() {
        viewModel.signUpTapped()
    }
    
    
    @objc private func googleTapped() {
        openURL("https://www.google.com")
    }
    
    @objc private func facebookTapped() {
        openURL("https://www.facebook.com")
    }
    
    private func openURL(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }
        let safariVC = SFSafariViewController(url: url)
        present(safariVC, animated: true)
    }
        
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == usernameTextField {
            passwordField.textField.becomeFirstResponder()
        } else {
            loginTapped()
        }
        return true
    }
    
    private func showAlert(_ message: String) {
        let ac = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }
}

private extension LoginViewController {
    func setupUI() {
        [headerLabel,
         usernameStackView,
         passwordField,
         forgetPasswordButton,
         loginButton,
         withLoginLabel,
         socialMediaStackView,
         signUpStackView].forEach {
            view.addSubview($0)
        }
        
        [usernameLabel, usernameView].forEach { usernameStackView.addArrangedSubview($0) }
        usernameView.addSubview(usernameTextField)
        
        [googleImageView, facebookImageView].forEach { socialMediaStackView.addArrangedSubview($0) }
        [signUpLabel, signUpButton].forEach { signUpStackView.addArrangedSubview($0) }
    }
    
    func setupConstraints() {
        headerLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(40)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        
        usernameStackView.snp.makeConstraints { make in
            make.top.equalTo(headerLabel.snp.bottom).offset(80)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        usernameView.snp.makeConstraints { $0.height.equalTo(45) }
        usernameTextField.snp.makeConstraints { $0.edges.equalToSuperview().inset(10) }
        
        passwordField.snp.makeConstraints { make in
            make.top.equalTo(usernameStackView.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        
        forgetPasswordButton.snp.makeConstraints { make in
            make.top.equalTo(passwordField.snp.bottom).offset(10)
            make.trailing.equalToSuperview().inset(30)
        }
        
        loginButton.snp.makeConstraints { make in
            make.top.equalTo(forgetPasswordButton.snp.bottom).offset(40)
            make.leading.trailing.equalToSuperview().inset(80)
            make.height.equalTo(60)
        }
        
        withLoginLabel.snp.makeConstraints { make in
            make.top.equalTo(loginButton.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }
        
        socialMediaStackView.snp.makeConstraints { make in
            make.top.equalTo(withLoginLabel.snp.bottom).offset(12)
            make.centerX.equalToSuperview()
        }
        googleImageView.snp.makeConstraints { $0.size.equalTo(40) }
        facebookImageView.snp.makeConstraints { $0.size.equalTo(40) }
        
        signUpStackView.snp.makeConstraints { make in
            make.top.equalTo(socialMediaStackView.snp.bottom).offset(36)
            make.centerX.equalToSuperview()
        }
    }
}

