//
//  LoginViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

enum LoginValidationError: LocalizedError {
    case emptyIdentifier
    case invalidIdentifier
    case emptyPassword
    
    var errorDescription: String? {
        switch self {
        case .emptyIdentifier:   return "Email və ya mobil nömrə boş ola bilməz."
        case .invalidIdentifier: return "Düzgün email və ya +994XXXXXXXXX formatında nömrə daxil et."
        case .emptyPassword:     return "Parol boş ola bilməz."
        }
    }
}

protocol LoginViewModeling: AnyObject {
    var identifier: String { get set }
    var password: String   { get set }
    func loginTapped()
    func forgotTapped()
    func signUpTapped()
    
    var onValidationStateChange: ((Bool) -> Void)? { get set }
    var onLoading: ((Bool) -> Void)? { get set }
    var onErrorMessage: ((String) -> Void)? { get set }
    var onLoggedIn: (() -> Void)? { get set }
    var onRouteForgot: (() -> Void)? { get set }
    var onRouteSignUp: (() -> Void)? { get set }
}

final class LoginViewModel: LoginViewModeling {
    
    var identifier: String = "" { didSet { validate() } }
    var password: String   = "" { didSet { validate() } }
    
    var onValidationStateChange: ((Bool) -> Void)?
    var onLoading: ((Bool) -> Void)?
    var onErrorMessage: ((String) -> Void)?
    var onLoggedIn: (() -> Void)?
    var onRouteForgot: (() -> Void)?
    var onRouteSignUp: (() -> Void)?
    
    private let auth: AuthLoginServicing
    
    private var isFormValid: Bool = false {
        didSet { onValidationStateChange?(isFormValid) }
    }
    
    init(auth: AuthLoginServicing = CoreDataAuthService()) { self.auth = auth }
    
    func loginTapped() {
        let errors = currentErrors()
        guard errors.isEmpty else {
            onErrorMessage?(errors.first?.localizedDescription ?? "Xəta baş verdi.")
            return
        }
        onLoading?(true)
        auth.login(identifier: identifier.trimmingCharacters(in: .whitespacesAndNewlines),
                   password: password) { [weak self] result in
            guard let self else { return }
            self.onLoading?(false)
            switch result {
            case .success:
                self.onLoggedIn?()
            case .failure(let err):
                self.onErrorMessage?(err.localizedDescription)
            }
        }
    }
    
    func forgotTapped() { onRouteForgot?() }
    func signUpTapped() { onRouteSignUp?() }
    
    private func validate() { isFormValid = currentErrors().isEmpty }
    
    private func currentErrors() -> [LoginValidationError] {
        var list: [LoginValidationError] = []
        let id = identifier.trimmingCharacters(in: .whitespacesAndNewlines)
        if id.isEmpty { list.append(.emptyIdentifier) }
        else if !(isValidEmail(id) || isValidAZPhone(id)) { list.append(.invalidIdentifier) }
        if password.isEmpty { list.append(.emptyPassword) }
        return list
    }
    
    private func isValidEmail(_ value: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: value)
    }
    private func isValidAZPhone(_ value: String) -> Bool {
        let cleaned = value.replacingOccurrences(of: " ", with: "")
        let regex = "^\\+994\\d{9}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: cleaned)
    }
}
