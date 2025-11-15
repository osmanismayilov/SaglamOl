//
//  AddCardViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class AddCardViewController: UIViewController, UITextFieldDelegate {
    
    private let header = PMHeaderView()
    private let scroll = UIScrollView()
    private let content = UIView()
    private let preview = CardPreviewView()
    
    private let nameField   = RoundedField(title: "Card Holder Name", placeholder: "John Doe")
    private let numberField = RoundedField(title: "Card Number",      placeholder: "0000 0000 0000 0000")
    private let expiryField = RoundedField(title: "Expiry Date",      placeholder: "04/28")
    private let cvvField    = RoundedField(title: "CVV",              placeholder: "000")
    
    private let saveButton: UIButton = {
        $0.setTitle("Save Card", for: .normal)
        $0.setTitleColor(.white, for: .normal)
        $0.backgroundColor = AppColors.primary
        $0.layer.cornerRadius = 24
        $0.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        return $0
    }(UIButton(type: .system))
    
    private let vm = AddCardViewModel()
    
    var onSaved: ((PaymentCard) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.bg
        
        saveButton.applyPrimary(enabled: false)
        
        layout()
        bind()
        
        nameField.textField.delegate = self
        numberField.textField.delegate = self
        expiryField.textField.delegate = self
        cvvField.textField.delegate   = self
        
        numberField.textField.keyboardType = .numberPad
        expiryField.textField.keyboardType = .numberPad
        cvvField.textField.keyboardType    = .numberPad
    }
    
    private func layout() {
        view.addSubview(header)
        view.addSubview(scroll)
        scroll.addSubview(content)
        
        header.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(4)
            make.leading.trailing.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        
        header.backButton.addTarget(self, action: #selector(tapBack), for: .touchUpInside)
        (header.subviews.compactMap { $0 as? UILabel }.first)?.text = "Add Card"
        header.setTitle("Add Card")
        
        scroll.snp.makeConstraints {
            $0.top.equalTo(header.snp.bottom).offset(12)
            $0.leading.trailing.bottom.equalToSuperview()
        }
        
        content.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalTo(scroll.snp.width)
        }
        
        content.addSubview(preview)
        preview.snp.makeConstraints {
            $0.top.equalToSuperview().inset(8)
            $0.leading.trailing.equalToSuperview().inset(24)
            $0.height.equalTo(180)
        }
        
        let grid = UIStackView(arrangedSubviews: [
            nameField,
            numberField,
        ])
        grid.axis = .vertical
        grid.spacing = 20
        
        let hStack = UIStackView(arrangedSubviews: [expiryField, cvvField])
        hStack.axis = .horizontal
        hStack.spacing = 16
        expiryField.snp.makeConstraints { $0.width.equalTo(cvvField).multipliedBy(1.1) }
        [expiryField, cvvField].forEach { field in
            field.setContentHuggingPriority(.defaultLow, for: .horizontal)
        }
        
        content.addSubview(grid)
        content.addSubview(hStack)
        content.addSubview(saveButton)
        
        grid.snp.makeConstraints {
            $0.top.equalTo(preview.snp.bottom).offset(24)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
        
        hStack.snp.makeConstraints {
            $0.top.equalTo(grid.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
        
        saveButton.snp.makeConstraints {
            $0.top.equalTo(hStack.snp.bottom).offset(36)
            $0.leading.trailing.equalToSuperview().inset(24)
            $0.height.equalTo(56)
            $0.bottom.equalToSuperview().inset(40)
        }
        saveButton.addTarget(self, action: #selector(tapSave), for: .touchUpInside)
    }
    
    private func bind() {
        vm.onPreviewUpdate = { [weak self] number, holder, expiry in
            self?.preview.update(numberPretty: number, holder: holder, expiry: expiry)
        }
        vm.onFormStateChange = { [weak self] isValid in
            self?.saveButton.applyPrimary(enabled: isValid)
        }
        vm.onValidationError = { [weak self] message in self?.showAlert(message) }
        vm.onSaved = { [weak self] card in self?.onSaved?(card) }
    }
    
    @objc private func tapBack() { navigationController?.popViewController(animated: true) }
    
    @objc private func tapSave() {
        vm.save()
    }
    
    private func showAlert(_ message: String) {
        let ac = UIAlertController(title: "Oops", message: message, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }
    
    func textFieldDidChangeSelection(_ textField: UITextField) {
        if textField == expiryField.textField {
            vm.updateExpiry(textField.text ?? "")
            textField.text = vm.formattedExpiryForField()
        }
    }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        let current = textField.text ?? ""
        guard let rangeInString = Range(range, in: current) else { return false }
        let updated = current.replacingCharacters(in: rangeInString, with: string)
        
        if textField == numberField.textField {
            let digits = updated.filter { $0.isNumber }
            let limited = String(digits.prefix(16))
            let formatted = limited.chunked(4).joined(separator: " ")
            textField.text = formatted
            vm.updateNumber(limited)
            return false
        }
        
        if textField == cvvField.textField {
            let digits = updated.filter { $0.isNumber }
            let limited = String(digits.prefix(3))
            textField.text = limited
            vm.updateCVV(limited)
            return false
        }
        
        if textField == nameField.textField {
            let upper = updated.uppercased()
            textField.text = upper
            vm.updateHolder(upper)
            return false
        }
        
        if textField == expiryField.textField {
            let digits = updated.filter { $0.isNumber }
            let limited = String(digits.prefix(4))
            if limited.count > 2 {
                let mm = String(limited.prefix(2))
                let yy = String(limited.suffix(limited.count - 2))
                textField.text = "\(mm)/\(yy)"
            } else {
                textField.text = limited
            }
            vm.updateExpiry(textField.text ?? "")
            return false
        }
        
        return true
    }
    
}
