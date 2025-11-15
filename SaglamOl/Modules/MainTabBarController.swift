//
//  MainTabBarController.swift
//  SaglamOl
//
//  Created by You on 12.10.25.
//

import UIKit
import SnapKit

struct TabSpec {
    let title: String
    let systemImage: String
}

final class MainTabBarController: UITabBarController {
    
    let customBar = BubbleTabBar()
    private let tabSpecs: [TabSpec]
    
    init(viewControllers: [UINavigationController], tabSpecs: [TabSpec]) {
        self.tabSpecs = tabSpecs
        super.init(nibName: nil, bundle: nil)
        self.viewControllers = viewControllers
        assert(viewControllers.count == tabSpecs.count, "VC count must match tab specs count")
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    static func makeDefault() -> MainTabBarController {
        let builder = AppModuleBuilder()
        
        let homeRouter = DefaultRouter()
        homeRouter.setRoot(builder.build(.home), animated: false)
        
        let chatRouter = DefaultRouter()
        chatRouter.setRoot(builder.build(.chatWeb), animated: false)
        
        let profileRouter = DefaultRouter()
        profileRouter.setRoot(builder.build(.profile), animated: false)
        
        let calendarRouter = DefaultRouter()
        calendarRouter.setRoot(builder.build(.calendar), animated: false)
        
        let specs: [TabSpec] = [
            .init(title: "Home",    systemImage: "house.fill"),
            .init(title: "Chat",    systemImage: "bubble.left.and.bubble.right.fill"),
            .init(title: "Person",  systemImage: "person.crop.circle.fill"),
            .init(title: "Calendar", systemImage: "calendar")
        ]
        
        return MainTabBarController(
            viewControllers: [
                homeRouter.navigationController,
                chatRouter.navigationController,
                profileRouter.navigationController,
                calendarRouter.navigationController
            ],
            tabSpecs: specs
        )
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupSystemTabbar()
        setupCustomBar()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tabBar.isHidden = true
    }
    
    private func setupSystemTabbar() {
        tabBar.isTranslucent = true
        tabBar.backgroundImage = UIImage()
        tabBar.shadowImage = UIImage()
        tabBar.clipsToBounds = true
    }
    
    private func setupCustomBar() {
        view.addSubview(customBar)
        customBar.snp.makeConstraints { make in
            make.leading.trailing.equalTo(view).inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(8)
            make.height.equalTo(72)
        }
        
        customBar.configure(items: tabSpecs.map { ($0.title, $0.systemImage) })
        customBar.onSelect = { [weak self] index in
            self?.selectTab(index)
        }
        
        customBar.setSelected(index: 0, animated: false)
        selectedIndex = 0
    }
    
    private func selectTab(_ index: Int) {
        guard index != selectedIndex,
              index >= 0, index < (viewControllers?.count ?? 0) else { return }
        let options: UIView.AnimationOptions = [.transitionCrossDissolve, .curveEaseInOut]
        UIView.transition(with: view, duration: 0.18, options: options) {
            self.selectedIndex = index
        }
    }
    
    func selectTab(index: Int, animated: Bool) {
        guard index >= 0, index < (viewControllers?.count ?? 0) else { return }
        customBar.setSelected(index: index, animated: animated)
        if animated {
            selectTab(index)
        } else {
            selectedIndex = index
        }
    }
}

extension MainTabBarController: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        SessionManager.shared.lastSelectedTab = tabBarController.selectedIndex
    }
}
