//
//  Router.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 09.11.25.
//

import UIKit

protocol Router {
    var navigationController: UINavigationController { get }
    func setRoot(_ vc: UIViewController, animated: Bool)
    func push(_ vc: UIViewController, animated: Bool)
    func pop(animated: Bool)
    func present(_ vc: UIViewController, animated: Bool)
    func dismiss(animated: Bool)
}

final class DefaultRouter: Router {
    let navigationController: UINavigationController

    init(navigationController: UINavigationController = UINavigationController()) {
        self.navigationController = navigationController
        navigationController.navigationBar.isHidden = true
    }

    func setRoot(_ vc: UIViewController, animated: Bool = false) {
        navigationController.setViewControllers([vc], animated: animated)
    }

    func push(_ vc: UIViewController, animated: Bool = true) {
        navigationController.pushViewController(vc, animated: animated)
    }

    func pop(animated: Bool = true) {
        navigationController.popViewController(animated: animated)
    }

    func present(_ vc: UIViewController, animated: Bool = true) {
        navigationController.present(vc, animated: animated)
    }

    func dismiss(animated: Bool = true) {
        navigationController.dismiss(animated: animated)
    }
}
