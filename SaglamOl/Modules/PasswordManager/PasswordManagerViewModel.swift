//
//  PasswordManagerViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol PasswordManagerViewModeling: AnyObject {
    
    var onButtonEnabled: ((Bool) -> Void)? { get set }
    var onValidationError: ((PasswordManagerViewModel.ValidationError) -> Void)? { get set }
    var onChangeSuccess: (() -> Void)? { get set }
    var onRouteForgot: (() -> Void)? { get set }
    
    func viewDidLoad()
    func updateCurrent(_ text: String)
    func updateNew(_ text: String)
    func updateConfirm(_ text: String)
    func submit()
    func forgotTapped()
}

final class PasswordManagerViewModel: PasswordManagerViewModeling {
    
    enum ValidationError {
        case emptyCurrent
        case newTooShort
        case newNeedsLetterAndDigit
        case confirmMismatch
        case sameAsOld
        case unknown(String?)
    }
    
    private var current = "" { didSet { reevaluate() } }
    private var newPass = "" { didSet { reevaluate() } }
    private var confirm = "" { didSet { reevaluate() } }
    
    var onButtonEnabled: ((Bool) -> Void)?
    var onValidationError: ((ValidationError) -> Void)?
    var onChangeSuccess: (() -> Void)?
    var onRouteForgot: (() -> Void)?
    
    private let service: PasswordServicing
    
    init(service: PasswordServicing = PasswordServiceStub()) {
        self.service = service
    }
    
    func viewDidLoad() {
        reevaluate()
    }
    
    func updateCurrent(_ text: String) { current = text }
    func updateNew(_ text: String)     { newPass = text }
    func updateConfirm(_ text: String) { confirm = text }
    
    func submit() {
        guard !current.isEmpty else { onValidationError?(.emptyCurrent); return }
        guard newPass.count >= 8 else { onValidationError?(.newTooShort); return }
        let hasLetter = newPass.range(of: "[A-Za-z]", options: .regularExpression) != nil
        let hasDigit  = newPass.range(of: "[0-9]", options: .regularExpression) != nil
        guard hasLetter && hasDigit else { onValidationError?(.newNeedsLetterAndDigit); return }
        guard newPass == confirm else { onValidationError?(.confirmMismatch); return }
        guard newPass != current else { onValidationError?(.sameAsOld); return }
        
        let req = PasswordChangeRequest(current: current, new: newPass)
        service.changePassword(req) { [weak self] result in
            switch result {
            case .success:
                self?.onChangeSuccess?()
            case .failure(let error):
                self?.onValidationError?(.unknown(error.localizedDescription))
            }
        }
    }
    
    func forgotTapped() { onRouteForgot?() }
    
    private func reevaluate() {
        let enabled = !current.isEmpty && !newPass.isEmpty && !confirm.isEmpty
        onButtonEnabled?(enabled)
    }
}
