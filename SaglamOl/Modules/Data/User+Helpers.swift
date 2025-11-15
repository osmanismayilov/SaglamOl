//
//  User+Helpers.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 12.11.25.
//

import CoreData
import CommonCrypto

extension User {
    static func find(byEmailOrPhone id: String, in ctx: NSManagedObjectContext) throws -> User? {
        let req: NSFetchRequest<User> = User.fetchRequest()
        if id.contains("@") {
            req.predicate = NSPredicate(format: "email ==[c] %@", id.lowercased())
        } else {
            let cleaned = id.replacingOccurrences(of: " ", with: "")
            req.predicate = NSPredicate(format: "phone == %@", cleaned)
        }
        req.fetchLimit = 1
        return try ctx.fetch(req).first
    }

    func setPassword(_ raw: String) {
        self.passwordHash = raw.sha256()
    }

    func checkPassword(_ raw: String) -> Bool {
        passwordHash == raw.sha256()
    }
}

extension String {
    func sha256() -> String {
        guard let data = self.data(using: .utf8) else { return self }
        var digest = [UInt8](repeating: 0, count: Int(CC_SHA256_DIGEST_LENGTH))
        data.withUnsafeBytes { CC_SHA256($0.baseAddress, CC_LONG(data.count), &digest) }
        return digest.map { String(format: "%02x", $0) }.joined()
    }
}
