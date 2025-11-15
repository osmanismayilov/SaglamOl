//
//  SettingsViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation
import UIKit

protocol SettingsViewModeling: AnyObject {
    var onReload: (() -> Void)? { get set }
    var onRouteBack: (() -> Void)? { get set }
    var onOpenNotifications: (() -> Void)? { get set }
    var onOpenPasswordManager: (() -> Void)? { get set }
    var onConfirmDelete: (() -> Void)? { get set }
    
    func viewDidLoad()
    func numberOfRows() -> Int
    func item(at indexPath: IndexPath) -> SettingsItem
    
    func didTapBack()
    func didSelectRow(at indexPath: IndexPath)
    func deleteAccountConfirmed()
}

final class SettingsViewModel: SettingsViewModeling {
    
    var onReload: (() -> Void)?
    var onRouteBack: (() -> Void)?
    var onOpenNotifications: (() -> Void)?
    var onOpenPasswordManager: (() -> Void)?
    var onConfirmDelete: (() -> Void)?
    
    private var items: [SettingsItem] = [
        .init(icon: "lightbulb", title: "Notification Setting", kind: .normal),
        .init(icon: "key",       title: "Password Manager",    kind: .normal),
        .init(icon: "person.fill.badge.minus", title: "Delete Account", kind: .destructive)
    ]
    
    func viewDidLoad() {
        onReload?()
    }
    
    func numberOfRows() -> Int { items.count }
    
    func item(at indexPath: IndexPath) -> SettingsItem {
        items[indexPath.row]
    }
    
    func didTapBack() { onRouteBack?() }
    
    func didSelectRow(at indexPath: IndexPath) {
        let selected = item(at: indexPath)
        switch selected.title {
        case "Notification Setting":
            onOpenNotifications?()
        case "Password Manager":
            onOpenPasswordManager?()
        case "Delete Account":
            onConfirmDelete?()
        default:
            break
        }
    }
    
    private let auth: AuthLoginServicing = CoreDataAuthService()
    
    func deleteAccountConfirmed() {
        auth.deleteCurrentAccount { [weak self] (result: Result<Void, Error>) in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    self?.routeToAuth()
                case .failure(let error):
                    print("Delete error:", error.localizedDescription)
                    let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    UIApplication.shared.windows.first?.rootViewController?.present(alert, animated: true)
                }
            }
        }
    }

    private func routeToAuth() {
        DispatchQueue.main.async {
            SessionManager.shared.logout()
            guard let window = UIApplication.shared.windows.first else { return }
            let nav = UINavigationController(rootViewController: LoginViewController())
            UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve) {
                window.rootViewController = nav
            }
        }
    }
}

