//
//  SignUpViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 02.10.25.
//

import UIKit
import SnapKit

final class SignUpViewController: UIViewController, UITextFieldDelegate {

    private let viewModel: SignUpViewModeling

    private let usernameStackView: UIStackView = {
        $0.axis = .vertical; $0.spacing = 6; $0.alignment = .fill; $0.distribution = .fill
        return $0
    }(UIStackView())

    private let usernameLabel: UILabel = {
        $0.text = "Full name"; $0.textColor = .black
        $0.font = .boldSystemFont(ofSize: 20); $0.textAlignment = .left
        return $0
    }(UILabel())

    private let usernameView: UIView = {
        $0.backgroundColor = .backgroundColorTextField; $0.layer.cornerRadius = 12
        return $0
    }(UIView())

    private let usernameTextField: UITextField = {
        $0.placeholder = "User name"; $0.textColor = .textField
        $0.font = .systemFont(ofSize: 16); $0.autocapitalizationType = .words; $0.returnKeyType = .next
        return $0
    }(UITextField())

    private let passwordField = LabeledSecureField(title: "Password",
                                                   placeholder: "*************")

    private let emailStackView: UIStackView = {
        $0.axis = .vertical; $0.spacing = 6; $0.alignment = .fill; $0.distribution = .fill
        return $0
    }(UIStackView())

    private let emailLabel: UILabel = {
        $0.text = "Email"; $0.textColor = .black
        $0.font = .boldSystemFont(ofSize: 20); $0.textAlignment = .left
        return $0
    }(UILabel())

    private let emailView: UIView = {
        $0.backgroundColor = .backgroundColorTextField; $0.layer.cornerRadius = 12
        return $0
    }(UIView())

    private let emailTextField: UITextField = {
        $0.placeholder = "example@example.com"; $0.textColor = .textField
        $0.font = .systemFont(ofSize: 16); $0.keyboardType = .emailAddress
        $0.autocapitalizationType = .none; $0.returnKeyType = .next
        return $0
    }(UITextField())

    private let numberStackView: UIStackView = {
        $0.axis = .vertical; $0.spacing = 6; $0.alignment = .fill; $0.distribution = .fill
        return $0
    }(UIStackView())

    private let numberLabel: UILabel = {
        $0.text = "Mobile Number"; $0.textColor = .black
        $0.font = .boldSystemFont(ofSize: 20); $0.textAlignment = .left
        return $0
    }(UILabel())

    private let numberView: UIView = {
        $0.backgroundColor = .backgroundColorTextField; $0.layer.cornerRadius = 12
        return $0
    }(UIView())

    private let numberTextField: UITextField = {
        $0.placeholder = "+994XXXXXXXXX"; $0.textColor = .textField
        $0.font = .systemFont(ofSize: 16); $0.keyboardType = .phonePad
        return $0
    }(UITextField())

    private let dateofbirthStackView: UIStackView = {
        $0.axis = .vertical; $0.spacing = 6; $0.alignment = .fill; $0.distribution = .fill
        return $0
    }(UIStackView())

    private let dateofbirthLabel: UILabel = {
        $0.text = "Date of birth"; $0.textColor = .black
        $0.font = .boldSystemFont(ofSize: 20); $0.textAlignment = .left
        return $0
    }(UILabel())

    private let dateofbirthView: UIView = {
        $0.backgroundColor = .backgroundColorTextField; $0.layer.cornerRadius = 12
        return $0
    }(UIView())

    private let dateofbirthTextField: UITextField = {
        $0.placeholder = "DD / MM / YYYY"; $0.textColor = .textField
        $0.font = .systemFont(ofSize: 16); $0.keyboardType = .numbersAndPunctuation
        return $0
    }(UITextField())

    private let policyLabel: UILabel = {
        $0.text = "By continuing, you agree to \n Terms of Use and Privacy Policy."
        $0.textColor = .black; $0.font = .systemFont(ofSize: 12)
        $0.textAlignment = .center; $0.numberOfLines = 0
        return $0
    }(UILabel())

    private let signUpButton: UIButton = {
        $0.setTitle("Sign Up", for: .normal); $0.setTitleColor(.white, for: .normal)
        $0.titleLabel?.font = .boldSystemFont(ofSize: 24); $0.backgroundColor = .background
        $0.layer.cornerRadius = 30; $0.isEnabled = false; $0.alpha = 0.5
        return $0
    }(UIButton(type: .system))

    private let withLoginLabel: UILabel = {
        $0.text = "or sign up with"; $0.textColor = .black
        $0.font = .systemFont(ofSize: 12); $0.textAlignment = .center
        return $0
    }(UILabel())

    private let socialMediaStackView: UIStackView = {
        $0.axis = .horizontal; $0.distribution = .fill; $0.alignment = .fill; $0.spacing = 12
        return $0
    }(UIStackView())

    private let googleImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup; $0.layer.cornerRadius = 20; $0.contentMode = .center
        return $0
    }(UIImageView(image: UIImage(named: "google_icon")))

    private let facebookImageView: UIImageView = {
        $0.backgroundColor = .backgroundColorSignup; $0.layer.cornerRadius = 20; $0.contentMode = .center
        return $0
    }(UIImageView(image: UIImage(named: "facebook_icon")))

    private let loginStackView: UIStackView = {
        $0.axis = .horizontal; $0.distribution = .fill; $0.alignment = .fill; $0.spacing = 2
        return $0
    }(UIStackView())

    private let loginLabel: UILabel = {
        $0.text = "Don't have an account?"; $0.textColor = .black
        $0.font = .systemFont(ofSize: 12); $0.textAlignment = .center
        return $0
    }(UILabel())

    private let loginButton: UIButton = {
        $0.setTitle("Login", for: .normal); $0.setTitleColor(.background, for: .normal)
        return $0
    }(UIButton(type: .system))

    private let datePicker = UIDatePicker()

    private let usernameHelp = UILabel()
    private let emailHelp = UILabel()
    private let numberHelp = UILabel()
    private let dobHelp = UILabel()
    private let passwordHelp = UILabel()

    private var touchedFields: Set<UITextField> = []

    init(viewModel: SignUpViewModeling = SignUpViewModel()) {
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
        setupDatePicker()

        numberTextField.text = "+994"
    }

    private func bindViewModel() {
        viewModel.onValidationStateChange = { [weak self] isValid in
            guard let self else { return }
            self.signUpButton.isEnabled = isValid
            UIView.animate(withDuration: 0.2) { self.signUpButton.alpha = isValid ? 1.0 : 0.5 }
        }
        viewModel.onLoading = { [weak self] isLoading in
            self?.view.isUserInteractionEnabled = !isLoading
            self?.signUpButton.alpha = isLoading ? 0.7 : (self?.signUpButton.isEnabled == true ? 1.0 : 0.5)
        }
        viewModel.onErrorMessage = { [weak self] message in
            self?.showAlert(message)
        }
        viewModel.onSignedUp = { [weak self] in
            guard let self else { return }
            let alert = UIAlertController(
                title: "Uğurlu qeydiyyat",
                message: "Qeydiyyat tamamlandı. Zəhmət olmasa daxil olun.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
                let loginVC = LoginViewController()
                self.navigationController?.pushViewController(loginVC, animated: true)
            }))
            self.present(alert, animated: true)
        }
        viewModel.onRouteLogin = { [weak self] in
            self?.navigationController?.pushViewController(LoginViewController(), animated: true)
        }
    }

    private func setupInteractions() {
        usernameTextField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        emailTextField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        numberTextField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        passwordField.textField.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)

        [usernameTextField, emailTextField, numberTextField, passwordField.textField, dateofbirthTextField].forEach {
            $0.addTarget(self, action: #selector(editingBegan(_:)), for: .editingDidBegin)
            $0.addTarget(self, action: #selector(editingEnded(_:)), for: .editingDidEnd)
        }

        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)

        numberTextField.delegate = self
        usernameTextField.delegate = self
        passwordField.textField.delegate = self
        emailTextField.delegate = self
    }

    @objc private func editingBegan(_ sender: UITextField) {
        touchedFields.insert(sender)
    }

    @objc private func editingEnded(_ sender: UITextField) {
        validateField(sender)
    }

    @objc private func textChanged(_ sender: UITextField) {
        if sender == usernameTextField {
            viewModel.fullName = sender.text ?? ""
        } else if sender == emailTextField {
            viewModel.email = sender.text ?? ""
        } else if sender == numberTextField {
            viewModel.phone = sender.text ?? ""
        } else if sender == passwordField.textField {
            viewModel.password = sender.text ?? ""
        }
    }

    @objc private func signUpTapped() {
        view.endEditing(true)
        [usernameTextField, emailTextField, numberTextField, passwordField.textField, dateofbirthTextField].forEach {
            touchedFields.insert($0)
            validateField($0)
        }
        viewModel.signUpTapped()
    }

    @objc private func loginTapped() {
        viewModel.loginTapped()
    }

    private func setupDatePicker() {
        datePicker.datePickerMode = .date
        if #available(iOS 13.4, *) { datePicker.preferredDatePickerStyle = .wheels }
        datePicker.maximumDate = Calendar.current.date(byAdding: .year, value: -13, to: Date())
        datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: -100, to: Date())
        datePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)

        let toolbar = UIToolbar(); toolbar.sizeToFit()
        let done = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(doneDatePicker))
        let flex = UIBarButtonItem(systemItem: .flexibleSpace)
        toolbar.items = [flex, done]

        dateofbirthTextField.inputView = datePicker
        dateofbirthTextField.inputAccessoryView = toolbar
    }

    @objc private func dateChanged(_ sender: UIDatePicker) {
        let fmt = DateFormatter(); fmt.dateFormat = "dd / MM / yyyy"
        dateofbirthTextField.text = fmt.string(from: sender.date)
        viewModel.dateOfBirth = sender.date
        if touchedFields.contains(dateofbirthTextField) {
            validateField(dateofbirthTextField)
        }
    }

    @objc private func doneDatePicker() {
        dateChanged(datePicker)
        dateofbirthTextField.resignFirstResponder()
    }

    private func showAlert(_ message: String) {
        let ac = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }

    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard textField == numberTextField else { return true }

        let current = textField.text ?? ""
        let ns = current as NSString
        let newText = ns.replacingCharacters(in: range, with: string)

        if !newText.hasPrefix("+994") { return false }

        let suffix = String(newText.dropFirst(4))
        let digitsOnly = suffix.allSatisfy({ $0.isNumber })
        if digitsOnly == false && !suffix.isEmpty { return false }

        if newText.count > 13 { return false }

        return true
    }

    private func validateField(_ field: UITextField) {
        guard touchedFields.contains(field) else { return }

        switch field {
        case usernameTextField:
            let name = field.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            setFieldState(view: usernameView, help: usernameHelp, valid: !name.isEmpty, message: "Tam ad boş ola bilməz.")

        case emailTextField:
            let email = field.text ?? ""
            setFieldState(view: emailView, help: emailHelp, valid: isValidEmail(email), message: "Email düzgün formatda deyil.")

        case numberTextField:
            let phone = field.text ?? ""
            setFieldState(view: numberView, help: numberHelp, valid: isValidPhoneFull(phone), message: "Mobil nömrə +994XXXXXXXXX formatında olmalıdır.")

        case passwordField.textField:
            let pwd = field.text ?? ""
            let ok = isStrongPassword(pwd)
            passwordField.setValidation(isValid: ok)
            passwordHelp.isHidden = ok
            passwordHelp.text = ok ? nil : "* Parol minimum 8 simvol, 1 rəqəm və 1 hərf olmalıdır."

        case dateofbirthTextField:
            if let dob = viewModel.dateOfBirth {
                let minAge = Calendar.current.date(byAdding: .year, value: -13, to: Date())!
                let ok = dob <= minAge
                setFieldState(view: dateofbirthView, help: dobHelp, valid: ok, message: "İstifadəçi ən azı 13 yaşında olmalıdır.")
            } else {
                setFieldState(view: dateofbirthView, help: dobHelp, valid: false, message: "Doğum tarixi seçilməyib.")
            }

        default: break
        }
    }
}

private extension SignUpViewController {
    func setupUI() {
        [usernameStackView,
         passwordField,
         emailStackView,
         numberStackView,
         dateofbirthStackView,
         policyLabel,
         signUpButton,
         withLoginLabel,
         socialMediaStackView,
         loginStackView].forEach { view.addSubview($0) }

        [usernameLabel, usernameView].forEach { usernameStackView.addArrangedSubview($0) }
        usernameView.addSubview(usernameTextField)

        [emailLabel, emailView].forEach { emailStackView.addArrangedSubview($0) }
        emailView.addSubview(emailTextField)

        [numberLabel, numberView].forEach { numberStackView.addArrangedSubview($0) }
        numberView.addSubview(numberTextField)

        [dateofbirthLabel, dateofbirthView].forEach { dateofbirthStackView.addArrangedSubview($0) }
        dateofbirthView.addSubview(dateofbirthTextField)

        [googleImageView, facebookImageView].forEach { socialMediaStackView.addArrangedSubview($0) }
        [loginLabel, loginButton].forEach { loginStackView.addArrangedSubview($0) }

        [usernameHelp, emailHelp, numberHelp, dobHelp, passwordHelp].forEach { styleHelpLabel($0) }
        usernameStackView.addArrangedSubview(usernameHelp)
        emailStackView.addArrangedSubview(emailHelp)
        numberStackView.addArrangedSubview(numberHelp)
        dateofbirthStackView.addArrangedSubview(dobHelp)

        view.addSubview(passwordHelp)
    }

    func setupConstraints() {
        usernameStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        usernameView.snp.makeConstraints { $0.height.equalTo(45) }
        usernameTextField.snp.makeConstraints { $0.edges.equalToSuperview().inset(10) }

        passwordField.snp.makeConstraints { make in
            make.top.equalTo(usernameStackView.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(30)
        }

        passwordHelp.snp.makeConstraints { make in
            make.top.equalTo(passwordField.snp.bottom).offset(6)
            make.leading.trailing.equalToSuperview().inset(30)
        }

        emailStackView.snp.makeConstraints { make in
            make.top.equalTo(passwordHelp.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        emailView.snp.makeConstraints { $0.height.equalTo(45) }
        emailTextField.snp.makeConstraints { $0.edges.equalToSuperview().inset(10) }

        numberStackView.snp.makeConstraints { make in
            make.top.equalTo(emailStackView.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        numberView.snp.makeConstraints { $0.height.equalTo(45) }
        numberTextField.snp.makeConstraints { $0.edges.equalToSuperview().inset(10) }

        dateofbirthStackView.snp.makeConstraints { make in
            make.top.equalTo(numberStackView.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(30)
        }
        dateofbirthView.snp.makeConstraints { $0.height.equalTo(45) }
        dateofbirthTextField.snp.makeConstraints { $0.edges.equalToSuperview().inset(10) }

        policyLabel.snp.makeConstraints { make in
            make.top.equalTo(dateofbirthStackView.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
        }
        signUpButton.snp.makeConstraints { make in
            make.top.equalTo(policyLabel.snp.bottom).offset(6)
            make.leading.trailing.equalToSuperview().inset(80)
            make.height.equalTo(60)
        }
        withLoginLabel.snp.makeConstraints { make in
            make.top.equalTo(signUpButton.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }
        socialMediaStackView.snp.makeConstraints { make in
            make.top.equalTo(withLoginLabel.snp.bottom).offset(12)
            make.centerX.equalToSuperview()
        }
        [googleImageView, facebookImageView].forEach { make in make.snp.makeConstraints { $0.size.equalTo(40) } }
        loginStackView.snp.makeConstraints { make in
            make.top.equalTo(socialMediaStackView.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
            make.bottom.lessThanOrEqualTo(view.safeAreaLayoutGuide.snp.bottom).inset(12)
        }
    }

    func styleHelpLabel(_ label: UILabel) {
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 11)
        label.numberOfLines = 0
        label.isHidden = true
    }

    func setFieldState(view: UIView, help: UILabel, valid: Bool, message: String? = nil) {
        view.layer.borderWidth = 1
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        if valid {
            view.layer.borderColor = UIColor.clear.cgColor
            help.isHidden = true
            help.text = nil
        } else {
            view.layer.borderColor = UIColor.systemRed.cgColor
            help.isHidden = false
            help.text = "* " + (message ?? "Bu xana düzgün doldurulmalıdır.")
        }
    }

    func isValidEmail(_ email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }

    func isValidPhoneFull(_ phone: String) -> Bool {
        let cleaned = phone.replacingOccurrences(of: " ", with: "")
        let regex = "^\\+994\\d{9}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: cleaned)
    }

    func isStrongPassword(_ password: String) -> Bool {
        let regex = "^(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: password)
    }
}

