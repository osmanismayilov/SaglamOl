//
//  AuthService.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol AuthServicing {
    func signUp(_ creds: SignUpCredentials, completion: @escaping (Result<Void, Error>) -> Void)
}

final class AuthServiceStub: AuthServicing {
    func signUp(_ creds: SignUpCredentials, completion: @escaping (Result<Void, Error>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            completion(.success(()))
        }
    }
}

