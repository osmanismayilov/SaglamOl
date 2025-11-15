//
//  CoreDataAuthService.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 12.11.25.
//

import Foundation
import CoreData

enum AuthError: LocalizedError {
    case alreadyExists
    case notFound
    case wrongPassword
    case unknown

    var errorDescription: String? {
        switch self {
        case .alreadyExists: return "Bu email/telefonla istifadəçi artıq mövcuddur."
        case .notFound:      return "Belə istifadəçi tapılmadı."
        case .wrongPassword: return "Parol yanlışdır."
        case .unknown:       return "Naməlum xəta."
        }
    }
}

final class CoreDataAuthService: AuthServicing, AuthLoginServicing {

    private let ctx: NSManagedObjectContext
    init(ctx: NSManagedObjectContext = CoreDataStack.shared.context) {
        self.ctx = ctx
    }

    func signUp(_ creds: SignUpCredentials, completion: @escaping (Result<Void, Error>) -> Void) {
        ctx.perform {
            do {
                let emailUser = try User.find(byEmailOrPhone: creds.email, in: self.ctx)
                let phoneUser = try User.find(byEmailOrPhone: creds.phone, in: self.ctx)
                if emailUser != nil || phoneUser != nil {
                    return completion(.failure(AuthError.alreadyExists))
                }

                let u = User(context: self.ctx)
                u.fullName = creds.fullName
                u.email = creds.email.lowercased()
                u.phone = creds.phone.replacingOccurrences(of: " ", with: "")
                u.birthday = creds.dateOfBirth
                u.createdAt = Date()
                u.setPassword(creds.password)

                try self.ctx.save()

                SessionManager.shared.setLoggedIn(user: u)
                completion(.success(()))
            } catch {
                completion(.failure(error))
            }
        }
    }

    func login(identifier: String, password: String, completion: @escaping (Result<Void, Error>) -> Void) {
        ctx.perform {
            do {
                guard let user = try User.find(byEmailOrPhone: identifier, in: self.ctx) else {
                    return completion(.failure(AuthError.notFound))
                }
                guard user.checkPassword(password) else {
                    return completion(.failure(AuthError.wrongPassword))
                }
                SessionManager.shared.setLoggedIn(user: user)
                completion(.success(()))
            } catch {
                completion(.failure(error))
            }
        }
    }

    func logout() { SessionManager.shared.logout() }

    func deleteCurrentAccount(completion: @escaping (Result<Void, Error>) -> Void) {
        ctx.perform {
            do {
                guard let user = SessionManager.shared.currentUser(in: self.ctx) else {
                    return completion(.failure(AuthError.notFound))
                }
                self.ctx.delete(user)
                try self.ctx.save()
                SessionManager.shared.logout()
                completion(.success(()))
            } catch {
                completion(.failure(error))
            }
        }
    }
}

