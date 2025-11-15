//
//  PasswordManagerViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class PasswordManagerViewController: UIViewController {

    private let viewModel: PasswordManagerViewModeling

    private let header = PasswordHeaderView()
    private let scrollView = UIScrollView()
    private let content = UIView()

    private let currentField = LabeledSecureField(title: "Current Password", placeholder: "************")
    private let forgotButton: UIButton = {
        $0.setTitle("Forgot Password?", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        $0.setTitleColor(.systemBlue, for: .normal)
        return $0
    }(UIButton(type: .system))
    private let newField = LabeledSecureField(title: "New Password", placeholder: "************")
    private let confirmField = LabeledSecureField(title: "Confirm New Password", placeholder: "************")

    private let changeButton: UIButton = {
        $0.setTitle("Change Password", for: .normal)
        $0.backgroundColor = .systemBlue
        $0.tintColor = .white
        $0.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        $0.layer.cornerRadius = 28
        $0.contentEdgeInsets = UIEdgeInsets(top: 16, left: 24, bottom: 16, right: 24)
        $0.isEnabled = false
        $0.alpha = 0.6
        return $0
    }(UIButton(type: .system))

    init(viewModel: PasswordManagerViewModeling = PasswordManagerViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setup()
        bind()
        wire()
        observeKeyboard()
        viewModel.viewDidLoad()
    }

    private func setup() {
        view.addSubview(scrollView)
        scrollView.addSubview(content)
        scrollView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        content.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(scrollView.snp.width)
        }

        content.addSubview(header)
        header.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
        }

        let stack = UIStackView(arrangedSubviews: [currentField, forgotButton, newField, confirmField])
        stack.axis = .vertical
        stack.spacing = 20
        content.addSubview(stack)
        content.addSubview(changeButton)

        stack.snp.makeConstraints { make in
            make.top.equalTo(header.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        forgotButton.snp.makeConstraints { make in
            make.height.equalTo(20)
        }
        changeButton.snp.makeConstraints { make in
            make.top.greaterThanOrEqualTo(stack.snp.bottom).offset(40)
            make.leading.trailing.equalToSuperview().inset(36)
            make.height.equalTo(56)
            make.bottom.equalToSuperview().inset(24)
        }

        [currentField.textField, newField.textField, confirmField.textField].forEach { tf in
            tf.delegate = self
            tf.addTarget(self, action: #selector(textChanged(_:)), for: .editingChanged)
        }
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func bind() {
        viewModel.onButtonEnabled = { [weak self] enabled in
            self?.changeButton.isEnabled = enabled
            self?.changeButton.alpha = enabled ? 1.0 : 0.6
        }
        viewModel.onValidationError = { [weak self] err in
            guard let self else { return }
            switch err {
            case .emptyCurrent:
                self.shake(self.currentField)
            case .newTooShort, .newNeedsLetterAndDigit, .sameAsOld:
                self.shake(self.newField)
            case .confirmMismatch:
                self.shake(self.confirmField)
            case .unknown(let msg):
                        self.showError(msg ?? "Something went wrong. Please try again.")
            }
        }
        viewModel.onChangeSuccess = {
            print("Password changed successfully")
        }
        viewModel.onRouteForgot = { [weak self] in
            print("Route: Forgot Password")
            self?.forgotFlowStub()
        }
    }

    private func wire() {
        header.backButton.addTarget(self, action: #selector(close), for: .touchUpInside)
        forgotButton.addTarget(self, action: #selector(forgotTapped), for: .touchUpInside)
        changeButton.addTarget(self, action: #selector(changePassword), for: .touchUpInside)
    }

    @objc private func close() { navigationController?.popViewController(animated: true) }

    @objc private func forgotTapped() { viewModel.forgotTapped() }

    @objc private func changePassword() { view.endEditing(true); viewModel.submit() }

    @objc private func textChanged(_ tf: UITextField) {
        if tf === currentField.textField { viewModel.updateCurrent(tf.text ?? "") }
        else if tf === newField.textField { viewModel.updateNew(tf.text ?? "") }
        else if tf === confirmField.textField { viewModel.updateConfirm(tf.text ?? "") }
    }

    private func shake(_ v: UIView) {
        let a = CABasicAnimation(keyPath: "position")
        a.duration = 0.05; a.repeatCount = 3; a.autoreverses = true
        a.fromValue = NSValue(cgPoint: CGPoint(x: v.center.x - 6, y: v.center.y))
        a.toValue = NSValue(cgPoint: CGPoint(x: v.center.x + 6, y: v.center.y))
        v.layer.add(a, forKey: "position")
    }

    private func observeKeyboard() {
        NotificationCenter.default.addObserver(self, selector: #selector(kbChange(_:)),
                                               name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
    }
    @objc private func kbChange(_ note: Notification) {
        guard let userInfo = note.userInfo,
              let end = (userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue,
              let duration = (userInfo[UIResponder.keyboardAnimationDurationUserInfoKey] as? NSNumber)?.doubleValue
        else { return }
        let inset = max(0, view.bounds.maxY - end.origin.y) + 8
        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset.bottom = inset
            self.scrollView.verticalScrollIndicatorInsets.bottom = inset
        }
    }

    private func forgotFlowStub() {
        print("Open Forgot Password flow")
    }
}

extension PasswordManagerViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === currentField.textField { newField.textField.becomeFirstResponder() }
        else if textField === newField.textField { confirmField.textField.becomeFirstResponder() }
        else { view.endEditing(true) }
        return true
    }
}
