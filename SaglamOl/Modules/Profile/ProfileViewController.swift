//
//  ProfileViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 14.10.25.
//

import UIKit
import SnapKit

final class ProfileViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    private let viewModel: ProfileViewModeling
    
    private let header = ProfileHeaderView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    
    init(viewModel: ProfileViewModeling = ProfileViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupTable()
        bind()
        wiring()
        viewModel.viewDidLoad()
        navigationController?.navigationBar.isHidden = true
    }
    
    private func wiring() {
        header.backButton.addTarget(self, action: #selector(didTapBack), for: .touchUpInside)
        header.editButton.addTarget(self, action: #selector(didTapEditAvatar), for: .touchUpInside)
    }
    
    private func setupTable() {
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.rowHeight = 72
        tableView.backgroundColor = .systemBackground
        tableView.register(ProfileMenuCell.self,
                           forCellReuseIdentifier: ProfileMenuCell.reuseID)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 88, right: 0)
        tableView.scrollIndicatorInsets = UIEdgeInsets(top: 0, left: 0, bottom: 88, right: 0)
        
        let container = UIView()
        container.addSubview(header)
        header.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
        }
        container.layoutIfNeeded()
        
        let headerWidth = (view.window?.windowScene?.screen.bounds.width) ?? view.bounds.width
        let size = header.systemLayoutSizeFitting(
            CGSize(width: headerWidth,
                   height: UIView.layoutFittingCompressedSize.height)
        )
        container.frame = CGRect(x: 0, y: 0, width: headerWidth, height: size.height + 24)
        header.frame = container.bounds.inset(
            by: UIEdgeInsets(top: 0, left: 0, bottom: 24, right: 0)
        )
        tableView.tableHeaderView = container
    }
    
    private func presentAvatarPicker() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        picker.delegate = self
        present(picker, animated: true)
    }
    
    private func bind() {
        viewModel.onReload = { [weak self] in
            self?.tableView.reloadData()
        }
        
        viewModel.onSetHeader = { [weak self] name, avatar in
            self?.header.set(name: name, avatar: avatar)
            self?.tableView.beginUpdates()
            self?.tableView.tableHeaderView = self?.tableView.tableHeaderView
            self?.tableView.endUpdates()
        }
        
        viewModel.onRouteBack = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
        
        viewModel.onEditAvatar = { [weak self] in
            self?.presentAvatarPicker()
        }
        
        viewModel.onShowLogout = { [weak self] in
            self?.showLogoutSheet()
        }
        
        viewModel.onLoggedOut = { [weak self] in
            guard let window = self?.view.window else { return }
            self?.hideLogoutSheet()
            
            let registerVC = RegisterViewController()
            let nav = UINavigationController(rootViewController: registerVC)
            
            UIView.transition(with: window,
                              duration: 0.3,
                              options: .transitionCrossDissolve,
                              animations: {
                window.rootViewController = nav
            }, completion: nil)
        }
        
        viewModel.onOpenPaymentMethod = { [weak self] in
            let vc = PaymentMethodViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }
        
        viewModel.onOpenEditProfile = { [weak self] in
            let vc = EditProfileViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }
        
        viewModel.onSettings = { [weak self] in
            let vc = SettingsViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }

        viewModel.onOpenFavorites = { [weak self] in
            self?.openFavorites()
        }

        viewModel.onOpenPrivacyPolicy = { [weak self] in
            let vc = PrivacyPolicyViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }

        viewModel.onOpenHelp = { [weak self] in
            let vc = HelpViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }

    }
    
    @objc private func didTapBack() {
        viewModel.didTapBack()
    }

    @objc private func didTapEditAvatar() {
        viewModel.didTapEditAvatar()
    }
    
    private func openFavorites() {
        if let tabBar = tabBarController as? MainTabBarController,
           let homeNav = tabBar.viewControllers?.first as? UINavigationController,
           let homeVC = homeNav.viewControllers.first(where: { $0 is HomeViewController }) as? HomeViewController {

            let sharedVM = homeVC.sharedViewModel()
            let favoritesVC = FavoritesViewController(viewModel: sharedVM)
            navigationController?.pushViewController(favoritesVC, animated: true)
            return
        }

        let homeVM = HomeViewModel()
        let favoritesVC = FavoritesViewController(viewModel: homeVM)
        navigationController?.pushViewController(favoritesVC, animated: true)
    }

}

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: ProfileMenuCell.reuseID,
            for: indexPath
        ) as! ProfileMenuCell
        
        let item = viewModel.item(at: indexPath)
        cell.configure(with: item)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.didSelectRow(at: indexPath)
    }
}

extension ProfileViewController {
    func showLogoutSheet() {
        guard let mainTabBar = tabBarController as? MainTabBarController else { return }
        guard mainTabBar.view.viewWithTag(9_999) == nil else { return }
        
        let dim = UIView()
        dim.tag = 9_999
        dim.backgroundColor = UIColor.black.withAlphaComponent(0.35)
        dim.alpha = 0
        dim.frame = mainTabBar.view.bounds
        dim.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        mainTabBar.view.addSubview(dim)
        
        let sheet = LogoutConfirmView()
        mainTabBar.view.addSubview(sheet)
        
        sheet.snp.makeConstraints { make in
            make.leading.trailing.equalTo(mainTabBar.view.safeAreaLayoutGuide).inset(12)
            make.top.equalTo(mainTabBar.view.snp.bottom)
        }
        mainTabBar.view.layoutIfNeeded()
        
        let tap = UITapGestureRecognizer(target: self,
                                         action: #selector(hideLogoutSheet))
        dim.addGestureRecognizer(tap)
        sheet.cancelButton.addTarget(self,
                                     action: #selector(hideLogoutSheet),
                                     for: .touchUpInside)
        sheet.confirmButton.addTarget(self,
                                      action: #selector(confirmLogout),
                                      for: .touchUpInside)
        
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        
        sheet.snp.remakeConstraints { make in
            make.leading.trailing.equalTo(mainTabBar.view.safeAreaLayoutGuide).inset(12)
            make.bottom.equalTo(mainTabBar.customBar.snp.top).offset(-12)
        }
        UIView.animate(withDuration: 0.28,
                       delay: 0,
                       options: [.curveEaseOut]) {
            dim.alpha = 1
            mainTabBar.view.layoutIfNeeded()
        }
    }
    
    @objc func hideLogoutSheet() {
        guard let mainTabBar = tabBarController as? MainTabBarController else { return }
        guard let dim = mainTabBar.view.viewWithTag(9_999) else { return }
        let sheet = mainTabBar.view.subviews.last(where: { $0 is LogoutConfirmView })
        
        sheet?.snp.remakeConstraints { make in
            make.leading.trailing.equalTo(mainTabBar.view.safeAreaLayoutGuide).inset(12)
            make.top.equalTo(mainTabBar.view.snp.bottom)
        }
        UIView.animate(withDuration: 0.25,
                       animations: {
            dim.alpha = 0
            mainTabBar.view.layoutIfNeeded()
        }, completion: { _ in
            sheet?.removeFromSuperview()
            dim.removeFromSuperview()
        })
    }
    
    @objc func confirmLogout() {
        viewModel.confirmLogout()
    }
}

extension ProfileViewController {
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let img = (info[.editedImage] ?? info[.originalImage]) as? UIImage
        if let img {
            self.header.avatarImageView.image = img
            ProfileStore.shared.updateAvatar(img)
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}

