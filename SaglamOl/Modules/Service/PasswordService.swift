//
//  PasswordService.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation

protocol PasswordServicing {
    func changePassword(_ req: PasswordChangeRequest, completion: @escaping (Result<Void, Error>) -> Void)
}

enum PasswordServiceError: Error { case network, unauthorized, unknown }

final class PasswordServiceStub: PasswordServicing {
    func changePassword(_ req: PasswordChangeRequest, completion: @escaping (Result<Void, Error>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            completion(.success(()))
        }
    }
}
