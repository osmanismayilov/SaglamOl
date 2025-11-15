//
//  ProfileViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit

protocol ProfileViewModeling: AnyObject {
    var onReload: (() -> Void)? { get set }
    var onSetHeader: ((String, UIImage?) -> Void)? { get set }
    var onRouteBack: (() -> Void)? { get set }
    var onEditAvatar: (() -> Void)? { get set }
    var onShowLogout: (() -> Void)? { get set }
    var onLoggedOut: (() -> Void)? { get set }
    var onOpenPaymentMethod: (() -> Void)? { get set }
    var onOpenEditProfile: (() -> Void)? { get set }
    var onOpenFavorites: (() -> Void)? { get set }
    var onSettings: (() -> Void)? { get set }
    var onOpenPrivacyPolicy: (() -> Void)? { get set }
    var onOpenHelp: (() -> Void)? { get set }
    
    func viewDidLoad()
    func numberOfRows() -> Int
    func item(at indexPath: IndexPath) -> MenuItem

    func didTapBack()
    func didTapEditAvatar()
    func didSelectRow(at indexPath: IndexPath)
    func confirmLogout()
}

final class ProfileViewModel: ProfileViewModeling {

    var onReload: (() -> Void)?
    var onSetHeader: ((String, UIImage?) -> Void)?
    var onRouteBack: (() -> Void)?
    var onEditAvatar: (() -> Void)?
    var onShowLogout: (() -> Void)?
    var onLoggedOut: (() -> Void)?
    var onOpenPaymentMethod: (() -> Void)?
    var onOpenEditProfile: (() -> Void)?
    var onOpenFavorites: (() -> Void)?
    var onSettings: (() -> Void)?
    var onOpenPrivacyPolicy: (() -> Void)?
    var onOpenHelp: (() -> Void)?

    private var profileObserver: NSObjectProtocol?

    private var userName: String
    private var avatar: UIImage?
    private var items: [MenuItem] = [
        .init(icon: "person.circle", title: "Profile"),
        .init(icon: "heart", title: "Favorite"),
        .init(icon: "creditcard", title: "Payment Method"),
        .init(icon: "lock", title: "Privacy Policy"),
        .init(icon: "gearshape", title: "Settings"),
        .init(icon: "questionmark.circle", title: "Help"),
        .init(icon: "rectangle.portrait.and.arrow.right", title: "Logout")
    ]

    init(userName: String = "John Doe", avatar: UIImage? = nil) {
        let store = ProfileStore.shared
        let profile = store.data

        self.userName = profile.fullName.isEmpty ? userName : profile.fullName
        self.avatar = store.avatarImage ?? avatar

        profileObserver = NotificationCenter.default.addObserver(
            forName: ProfileStore.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            guard let self else { return }
            let p = ProfileStore.shared.data
            self.userName = p.fullName.isEmpty ? "John Doe" : p.fullName
            self.avatar = ProfileStore.shared.avatarImage
            self.onSetHeader?(self.userName, self.avatar)
        }
    }
        
    deinit {
        if let o = profileObserver {
            NotificationCenter.default.removeObserver(o)
        }
    }


    func viewDidLoad() {
        onSetHeader?(userName, avatar)
        onReload?()
    }

    func numberOfRows() -> Int { items.count }
    func item(at indexPath: IndexPath) -> MenuItem { items[indexPath.row] }

    func didTapBack() { onRouteBack?() }
    func didTapEditAvatar() { onEditAvatar?() }

    func didSelectRow(at indexPath: IndexPath) {
        let item = items[indexPath.row]
        switch item.title {
        case "Logout":
            onShowLogout?()
        case "Payment Method":
            onOpenPaymentMethod?()
        case "Profile":
            onOpenEditProfile?()
        case "Favorite":
            onOpenFavorites?()
        case "Settings":
            onSettings?()
        case "Privacy Policy":
            onOpenPrivacyPolicy?()
        case "Help":
            onOpenHelp?()
        default:
            print("Selected:", item.title)
        }
    }


    func confirmLogout() {
        onLoggedOut?()
    }
}

