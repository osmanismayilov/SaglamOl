//
//  EditProfileViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 14.10.25.
//

import UIKit
import SnapKit

final class EditProfileViewController: UIViewController, UITextFieldDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    private let viewModel: EditProfileViewModeling
    private let baseBottomInset: CGFloat = 88

    private let header = EditHeaderView()
    private let scrollView = UIScrollView()
    private let content = UIView()
    private let fullNameField = LabeledField(title: "Full Name", placeholder: "John Doe")
    private let phoneField = LabeledField(title: "Phone Number", placeholder: "+123 567 89000")
    private let emailField = LabeledField(title: "Email", placeholder: "johndoe@example.com")
    private let dobField = LabeledField(title: "Date Of Birth", placeholder: "DD / MM / YYYY")

    private let updateButton: UIButton = {
        $0.setTitle("Update Profile", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        $0.backgroundColor = .systemBlue
        $0.tintColor = .white
        $0.layer.cornerRadius = 28
        $0.contentEdgeInsets = UIEdgeInsets(top: 16, left: 24, bottom: 16, right: 24)
        $0.isEnabled = false
        $0.alpha = 0.6
        return $0
    }(UIButton(type: .system))
    
    private lazy var datePicker: UIDatePicker = {
        $0.datePickerMode = .date
        $0.preferredDatePickerStyle = .wheels
        $0.maximumDate = Date()
        return $0
    }(UIDatePicker())

    init(viewModel: EditProfileViewModeling) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    convenience init() {
        self.init(viewModel: EditProfileViewModel(
            initial: .init(fullName: "John Doe", phone: "+123 567 89000",
                           email: "johndoe@example.com", birthday: nil)))
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setup()
        bind()
        wire()
    }
    
    private func presentImagePicker() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        picker.delegate = self
        present(picker, animated: true)
    }

    private func setup() {
        view.addSubview(scrollView)
        scrollView.addSubview(content)
        scrollView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
        content.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalTo(scrollView.snp.width)
        }

        scrollView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: baseBottomInset, right: 0)
        scrollView.verticalScrollIndicatorInsets = scrollView.contentInset


        content.addSubview(header)
        header.snp.makeConstraints { $0.top.leading.trailing.equalToSuperview() }

        let stack = UIStackView(arrangedSubviews: [fullNameField, phoneField, emailField, dobField])
        stack.axis = .vertical; stack.spacing = 20
        content.addSubview(stack)
        content.addSubview(updateButton)

        stack.snp.makeConstraints {
            $0.top.equalTo(header.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
        }
        updateButton.snp.makeConstraints {
            $0.top.greaterThanOrEqualTo(stack.snp.bottom).offset(32)
            $0.leading.trailing.equalToSuperview().inset(36)
            $0.height.equalTo(56)
            $0.bottom.equalToSuperview().inset(24)
        }

        phoneField.textField.keyboardType = .phonePad
        emailField.textField.keyboardType = .emailAddress
        emailField.textField.autocapitalizationType = .none

        dobField.textField.inputView = datePicker
        let toolbar = UIToolbar(frame: .init(x: 0, y: 0, width: 0, height: 44))
        toolbar.items = [.flexibleSpace(), .init(barButtonSystemItem: .done, target: self, action: #selector(donePickingDate))]
        dobField.textField.inputAccessoryView = toolbar
    }

    private func bind() {
        let p = ProfileStore.shared.data
        fullNameField.textField.text = p.fullName
        phoneField.textField.text = p.phone
        emailField.textField.text = p.email
        dobField.textField.text = p.birthday.map { EditProfileViewModel.df.string(from: $0) }

        viewModel.onFill = { [weak self] m in
            self?.fullNameField.textField.text = m.fullName
            self?.phoneField.textField.text = m.phone
            self?.emailField.textField.text = m.email
            self?.dobField.textField.text = m.birthday.map { EditProfileViewModel.df.string(from: $0) }
        }

        viewModel.onDOBText = { [weak self] text in self?.dobField.textField.text = text }

        viewModel.onValidationError = { [weak self] err in
            guard let self else { return }
            switch err {
            case .emptyName: self.shake(self.fullNameField)
            case .invalidEmail: self.shake(self.emailField)
            }
        }

        viewModel.onSubmitSuccess = { [weak self] updated in
            ProfileStore.shared.update(from: updated)
            self?.navigationController?.popViewController(animated: true)
        }

        viewModel.onButtonEnabled = { [weak self] enabled in
            self?.updateButton.isEnabled = enabled
            self?.updateButton.alpha = enabled ? 1.0 : 0.6
        }

        viewModel.onPickImage = { [weak self] in
            self?.presentImagePicker()
        }
    }

    private func wire() {
        header.backButton.addTarget(self, action: #selector(close), for: .touchUpInside)
        header.editAvatarButton.addTarget(self, action: #selector(changeAvatar), for: .touchUpInside)
        updateButton.addTarget(self, action: #selector(updateProfile), for: .touchUpInside)

        [fullNameField.textField, phoneField.textField, emailField.textField, dobField.textField].forEach {
            $0.delegate = self
        }
        fullNameField.textField.addTarget(self, action: #selector(nameChanged), for: .editingChanged)
        phoneField.textField.addTarget(self, action: #selector(phoneChanged), for: .editingChanged)
        emailField.textField.addTarget(self, action: #selector(emailChanged), for: .editingChanged)

        observeKeyboard()
    }

    @objc private func close() { navigationController?.popViewController(animated: true) }
    @objc private func changeAvatar() { viewModel.changeAvatarTapped() }
    @objc private func updateProfile() { view.endEditing(true); viewModel.submit() }
    @objc private func nameChanged(_ tf: UITextField) { viewModel.updateFullName(tf.text ?? "") }
    @objc private func phoneChanged(_ tf: UITextField) { viewModel.updatePhone(tf.text ?? "") }
    @objc private func emailChanged(_ tf: UITextField) { viewModel.updateEmail(tf.text ?? "") }
    @objc private func donePickingDate() { viewModel.updateBirthday(datePicker.date); dobField.textField.resignFirstResponder() }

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
        guard let ui = note.userInfo,
              let end = (ui[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue,
              let duration = (ui[UIResponder.keyboardAnimationDurationUserInfoKey] as? NSNumber)?.doubleValue
        else { return }

        let keyboardHeight = max(0, view.bounds.maxY - end.origin.y)
        let bottom = keyboardHeight > 0 ? keyboardHeight + 8 : baseBottomInset

        let insets = UIEdgeInsets(top: 0, left: 0, bottom: bottom, right: 0)
        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset = insets
            self.scrollView.verticalScrollIndicatorInsets = insets
        }
    }

    private func presentImagePickerStub() { print("Open image picker") }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool { view.endEditing(true); return true }
}

extension EditProfileViewController {
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let img = (info[.editedImage] ?? info[.originalImage]) as? UIImage
        if let img {
            self.header.avatarImageView.image = img
            ProfileStore.shared.updateAvatar(img)
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}
