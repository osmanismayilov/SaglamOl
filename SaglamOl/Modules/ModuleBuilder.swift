//
//  Builder.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 09.11.25.
//

import UIKit

enum AppModule {
    case home
    case chatWeb
    case profile
    case calendar
}

protocol ModuleBuilder {
    func build(_ module: AppModule) -> UIViewController
}

struct AppModuleBuilder: ModuleBuilder {
    func build(_ module: AppModule) -> UIViewController {
        switch module {
        case .home:
            return HomeViewController()
        case .chatWeb:
            return WebChatGPTViewController()
        case .profile:
            return ProfileViewController()
        case .calendar:
            return ToDoListViewController()
        }
    }
}
