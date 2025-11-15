//
//  SessionManager.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 12.11.25.
//

import Foundation
import CoreData

final class SessionManager {
    static let shared = SessionManager()
    private init() {}

    private let userIDKey = "auth.loggedInUser.objectID"
    private let lastTabKey = "ui.lastSelectedTab"

    var loggedInUserURI: URL? {
        get { UserDefaults.standard.url(forKey: userIDKey) }
        set {
            if let v = newValue { UserDefaults.standard.set(v, forKey: userIDKey) }
            else { UserDefaults.standard.removeObject(forKey: userIDKey) }
        }
    }

    var isLoggedIn: Bool { loggedInUserURI != nil }

    var lastSelectedTab: Int {
        get { max(0, UserDefaults.standard.integer(forKey: lastTabKey)) }
        set { UserDefaults.standard.set(newValue, forKey: lastTabKey) }
    }

    func setLoggedIn(user: User) {
        loggedInUserURI = user.objectID.uriRepresentation()
    }

    func currentUser(in ctx: NSManagedObjectContext) -> User? {
        guard let uri = loggedInUserURI,
              let id = ctx.persistentStoreCoordinator?.managedObjectID(forURIRepresentation: uri)
        else { return nil }
        return (try? ctx.existingObject(with: id)) as? User
    }

    func logout() { loggedInUserURI = nil }
}

