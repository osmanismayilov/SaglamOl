//
//  SettingsViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import UIKit
import SnapKit

final class SettingsViewController: UIViewController {

    private let viewModel: SettingsViewModeling

    private let header = SettingsHeaderView()
    private let tableView = UITableView(frame: .zero, style: .plain)

    init(viewModel: SettingsViewModeling = SettingsViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setup()
        bind()
        wire()
        viewModel.viewDidLoad()
    }

    private func setup() {
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }

        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.rowHeight = 68
        tableView.register(SettingsCell.self, forCellReuseIdentifier: SettingsCell.reuseID)

        let container = UIView()
        container.addSubview(header)
        header.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
        }
        container.layoutIfNeeded()
        let w = (view.window?.windowScene?.screen.bounds.width) ?? view.bounds.width
        let h = header.systemLayoutSizeFitting(CGSize(width: w, height: 0)).height + 12
        container.frame = CGRect(x: 0, y: 0, width: w, height: h)
        header.frame = container.bounds
        tableView.tableHeaderView = container
    }

    private func bind() {
        viewModel.onReload = { [weak self] in self?.tableView.reloadData() }
        viewModel.onRouteBack = { [weak self] in self?.navigationController?.popViewController(animated: true) }

        viewModel.onOpenNotifications = { [weak self] in
            guard let self else { return }
            let vc = NotificationSettingsViewController(viewModel: NotificationSettingsViewModel())
            self.navigationController?.pushViewController(vc, animated: true)
        }
        viewModel.onOpenPasswordManager = { [weak self] in
            guard let self else { return }
            let vc = PasswordManagerViewController(viewModel: PasswordManagerViewModel())
            self.navigationController?.pushViewController(vc, animated: true)
        }
        viewModel.onConfirmDelete = { [weak self] in
            self?.presentDeleteAlert()
        }
    }

    private func wire() {
        header.backButton.addTarget(self, action: #selector(close), for: .touchUpInside)
    }

    @objc private func close() { viewModel.didTapBack() }

    private func presentDeleteAlert() {
        let ac = UIAlertController(title: "Delete Account?", message: "This action cannot be undone.", preferredStyle: .actionSheet)
        ac.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { [weak self] _ in
            self?.viewModel.deleteAccountConfirmed()
        }))
        ac.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        if let pop = ac.popoverPresentationController {
            pop.sourceView = self.view
            pop.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.maxY-40, width: 1, height: 1)
        }
        present(ac, animated: true)
    }
}

extension SettingsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SettingsCell.reuseID, for: indexPath) as! SettingsCell
        cell.configure(with: viewModel.item(at: indexPath))
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.didSelectRow(at: indexPath)
    }
}
