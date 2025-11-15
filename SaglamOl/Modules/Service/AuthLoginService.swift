//
//  AuthLoginService.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol AuthLoginServicing {
    func login(identifier: String, password: String, completion: @escaping (Result<Void, Error>) -> Void)
    func logout()
    func deleteCurrentAccount(completion: @escaping (Result<Void, Error>) -> Void)
}

final class AuthLoginServiceStub: AuthLoginServicing {
    func login(identifier: String, password: String, completion: @escaping (Result<Void, Error>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            completion(.success(()))
        }
    }

    func logout() {
        SessionManager.shared.logout()
    }

    func deleteCurrentAccount(completion: @escaping (Result<Void, Error>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            completion(.failure(NSError(domain: "stub", code: -1, userInfo: [NSLocalizedDescriptionKey: "Stub service does not delete."])))
        }
    }
}

