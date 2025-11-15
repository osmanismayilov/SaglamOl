//
//  ProfileStore.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 14.11.25.
//

import UIKit

struct UserProfileData: Codable {
    var fullName: String
    var phone: String
    var email: String
    var birthday: Date?
    var avatarImageData: Data?
}

final class ProfileStore {
    static let shared = ProfileStore()
    private init() { load() }

    static let didChangeNotification = Notification.Name("ProfileStore.didChangeNotification")

    private let key = "ProfileStore.userProfile"

    private(set) var data = UserProfileData(
        fullName: "John Doe",
        phone: "+123 567 89000",
        email: "johndoe@example.com",
        birthday: nil,
        avatarImageData: nil
    )

    var avatarImage: UIImage? {
        guard let d = data.avatarImageData else { return nil }
        return UIImage(data: d)
    }

    func update(from fields: EditProfileFields) {
        data.fullName = fields.fullName
        data.phone = fields.phone
        data.email = fields.email
        data.birthday = fields.birthday
        save()
        notify()
    }

    func updateAvatar(_ image: UIImage) {
        data.avatarImageData = image.jpegData(compressionQuality: 0.9)
        save()
        notify()
    }

    private func notify() {
        NotificationCenter.default.post(name: Self.didChangeNotification, object: nil)
    }

    private func save() {
        do {
            let encoded = try JSONEncoder().encode(data)
            UserDefaults.standard.set(encoded, forKey: key)
        } catch {
            print("ProfileStore save error:", error)
        }
    }

    private func load() {
        guard let d = UserDefaults.standard.data(forKey: key) else { return }
        do {
            data = try JSONDecoder().decode(UserProfileData.self, from: d)
        } catch {
            print("ProfileStore load error:", error)
        }
    }
}
