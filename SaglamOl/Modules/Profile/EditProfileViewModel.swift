//
//  EditProfileViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol EditProfileViewModeling: AnyObject {
    func updateFullName(_ text: String)
    func updatePhone(_ text: String)
    func updateEmail(_ text: String)
    func updateBirthday(_ date: Date?)
    func submit()
    func changeAvatarTapped()

    var onFill: ((EditProfileFields) -> Void)? { get set }
    var onDOBText: ((String?) -> Void)? { get set }
    var onValidationError: ((EditProfileViewModel.ValidationError) -> Void)? { get set }
    var onSubmitSuccess: ((EditProfileFields) -> Void)? { get set }
    var onButtonEnabled: ((Bool) -> Void)? { get set }
    var onPickImage: (() -> Void)? { get set }
}

final class EditProfileViewModel: EditProfileViewModeling {

    enum ValidationError { case emptyName, invalidEmail }

    private(set) var fields: EditProfileFields {
        didSet { evaluateButtonState() }
    }

    var onFill: ((EditProfileFields) -> Void)?
    var onDOBText: ((String?) -> Void)?
    var onValidationError: ((ValidationError) -> Void)?
    var onSubmitSuccess: ((EditProfileFields) -> Void)?
    var onButtonEnabled: ((Bool) -> Void)?
    var onPickImage: (() -> Void)?

    init(initial: EditProfileFields) { self.fields = initial }

    func updateFullName(_ text: String) { fields.fullName = text }
    func updatePhone(_ text: String)    { fields.phone = text }
    func updateEmail(_ text: String)    { fields.email = text }
    func updateBirthday(_ date: Date?) {
        fields.birthday = date
        onDOBText?(date.map { Self.df.string(from: $0) })
    }
    func changeAvatarTapped() { onPickImage?() }

    func submit() {
        guard !fields.fullName.trimmingCharacters(in: .whitespaces).isEmpty
        else { onValidationError?(.emptyName); return }

        guard Self.isValidEmail(fields.email)
        else { onValidationError?(.invalidEmail); return }

        onSubmitSuccess?(fields)
    }

    private func evaluateButtonState() {
        let enabled = !fields.fullName.trimmingCharacters(in: .whitespaces).isEmpty
        && Self.isValidEmail(fields.email)
        onButtonEnabled?(enabled)
    }

    private static func isValidEmail(_ s: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: s)
    }

    static let df: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "dd / MM / yyyy"
        return df
    }()
}
