//
//  SignUpViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

enum SignUpValidationError: LocalizedError, Equatable {
    case emptyFullName
    case invalidEmail
    case invalidPhone
    case weakPassword
    case invalidDOB(String)

    var errorDescription: String? {
        switch self {
        case .emptyFullName:          return "Tam ad boş ola bilməz."
        case .invalidEmail:           return "Email düzgün formatda deyil."
        case .invalidPhone:           return "Mobil nömrə +994XXXXXXXXX formatında olmalıdır."
        case .weakPassword:           return "Parol minimum 8 simvol, 1 rəqəm və 1 hərf olmalıdır."
        case .invalidDOB(let m):      return m
        }
    }
}

protocol SignUpViewModeling: AnyObject {
    var fullName: String { get set }
    var email: String    { get set }
    var phone: String    { get set }
    var password: String { get set }
    var dateOfBirth: Date? { get set }

    func signUpTapped()
    func loginTapped()

    var onValidationStateChange: ((Bool) -> Void)? { get set }
    var onErrorMessage: ((String) -> Void)? { get set }
    var onLoading: ((Bool) -> Void)? { get set }
    var onSignedUp: (() -> Void)? { get set }
    var onRouteLogin: (() -> Void)? { get set }
}

final class SignUpViewModel: SignUpViewModeling {

    var fullName: String = ""  { didSet { validateAll() } }
    var email: String = ""     { didSet { validateAll() } }
    var phone: String = ""     { didSet { validateAll() } }
    var password: String = ""  { didSet { validateAll() } }
    var dateOfBirth: Date?     { didSet { validateAll() } }

    var onValidationStateChange: ((Bool) -> Void)?
    var onErrorMessage: ((String) -> Void)?
    var onLoading: ((Bool) -> Void)?
    var onSignedUp: (() -> Void)?
    var onRouteLogin: (() -> Void)?

    private let auth: (AuthServicing & AuthLoginServicing)
    private var isFormValid: Bool = false { didSet { onValidationStateChange?(isFormValid) } }

    init(auth: AuthServicing & AuthLoginServicing = CoreDataAuthService()) {
            self.auth = auth
        }

    func signUpTapped() {
        let errors = currentErrors()
        guard errors.isEmpty else {
            onErrorMessage?(errors.first?.localizedDescription ?? "Xəta baş verdi.")
            return
        }
        guard let dob = dateOfBirth else { return }

        onLoading?(true)
        let creds = SignUpCredentials(
            fullName: fullName.trimmingCharacters(in: .whitespacesAndNewlines),
            email: email.lowercased(),
            phone: phone.replacingOccurrences(of: " ", with: ""),
            password: password,
            dateOfBirth: dob
        )
        auth.signUp(creds) { [weak self] result in
            guard let self else { return }
            self.onLoading?(false)
            switch result {
            case .success: self.onSignedUp?()
            case .failure(let err): self.onErrorMessage?(err.localizedDescription)
            }
        }
    }

    func loginTapped() { onRouteLogin?() }

    private func validateAll() { isFormValid = currentErrors().isEmpty }

    private func currentErrors() -> [SignUpValidationError] {
        var errors: [SignUpValidationError] = []

        if fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            errors.append(.emptyFullName)
        }
        if !isValidEmail(email) {
            errors.append(.invalidEmail)
        }
        if !isValidPhone(phone) {
            errors.append(.invalidPhone)
        }
        if !isStrongPassword(password) {
            errors.append(.weakPassword)
        }
        if let dob = dateOfBirth {
            let minAgeDate = Calendar.current.date(byAdding: .year, value: -13, to: Date())!
            if dob > minAgeDate {
                errors.append(.invalidDOB("İstifadəçi ən azı 13 yaşında olmalıdır."))
            }
        } else {
            errors.append(.invalidDOB("Doğum tarixi seçilməyib."))
        }
        return errors
    }

    private func isValidEmail(_ email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }

    private func isValidPhone(_ phone: String) -> Bool {
        let cleaned = phone.replacingOccurrences(of: " ", with: "")
        let regex = "^\\+994\\d{9}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: cleaned)
    }

    private func isStrongPassword(_ password: String) -> Bool {
        let regex = "^(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: password)
    }
}
