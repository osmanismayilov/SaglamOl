//
//  AddCardViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import Foundation

final class AddCardViewModel {
    var holderName: String = ""
    var number: String = ""
    var expiry: String = ""
    var cvv: String = ""

    var onPreviewUpdate: ((String, String, String) -> Void)?
    var onValidationError: ((String) -> Void)?
    var onSaved: ((PaymentCard) -> Void)?
    var onFormStateChange: ((Bool) -> Void)?

    func updateHolder(_ text: String) {
        holderName = text.uppercased()
        pushPreview(); pushFormState()
    }

    func updateNumber(_ text: String) {
        let digits = text.filter(\.isNumber)
        number = String(digits.prefix(16))
        pushPreview(); pushFormState()
    }

    func updateExpiry(_ text: String) {
        expiry = text
        pushPreview(); pushFormState()
    }

    func updateCVV(_ text: String) {
        let digits = text.filter(\.isNumber)
        cvv = String(digits.prefix(3))
        pushFormState()
    }

    func formattedNumberForField() -> String {
        number.chunked(4).joined(separator: " ")
    }

    func formattedExpiryForField() -> String {
        let d = expiry.filter(\.isNumber)
        if d.count <= 2 { return d }
        let mm = String(d.prefix(2))
        let yy = String(d.dropFirst(2).prefix(2))
        return yy.isEmpty ? mm : "\(mm)/\(yy)"
    }

    private func isFormValid() -> Bool {
        let hnOK  = holderName.trimmingCharacters(in: .whitespaces).count >= 2
        let numOK = number.count == 16
        let exOK  = expiry.matches(#"^(0[1-9]|1[0-2])/[0-9]{2}$"#)
        let cvvOK = cvv.count == 3
        return hnOK && numOK && exOK && cvvOK
    }

    private func pushPreview() {
        onPreviewUpdate?(
            formattedNumberForField(),
            holderName.isEmpty ? "JOHN DOE" : holderName,
            formattedExpiryForField().isEmpty ? "04/28" : formattedExpiryForField()
        )
    }

    private func pushFormState() {
        onFormStateChange?(isFormValid())
    }

    func save() {
        guard isFormValid() else {
            onValidationError?("Please complete the form correctly.")
            return
        }

        let card = PaymentCard(
            holderName: holderName,
            number: number,
            expiry: expiry,
            cvv: cvv
        )
        onSaved?(card)
    }
}

