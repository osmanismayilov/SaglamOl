//
//  RegisterViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol RegisterViewModeling: AnyObject {
    var onOpenLogin: (() -> Void)? { get set }
    var onOpenSignUp: (() -> Void)? { get set }

    func loginTapped()
    func signUpTapped()
}

final class RegisterViewModel: RegisterViewModeling {
    var onOpenLogin: (() -> Void)?
    var onOpenSignUp: (() -> Void)?

    func loginTapped()  { onOpenLogin?() }
    func signUpTapped() { onOpenSignUp?() }
}
