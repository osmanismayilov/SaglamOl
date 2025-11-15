//
//  NotificationSettingsViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//


import UIKit
import SnapKit

final class NotificationSettingsViewController: UIViewController {

    private let viewModel: NotificationSettingsViewModeling

    private let header = NotificationHeaderView()
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    init(viewModel: NotificationSettingsViewModeling = NotificationSettingsViewModel()) {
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
        tableView.register(NotificationToggleCell.self,
                           forCellReuseIdentifier: NotificationToggleCell.reuseID)
        tableView.rowHeight = 56
        tableView.separatorStyle = .none

        tableView.backgroundColor = .clear
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        }

        let container = UIView()
        container.backgroundColor = .clear

        header.backgroundColor = .clear
        container.addSubview(header)

        header.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
        }

        container.layoutIfNeeded()

        let w = (view.window?.windowScene?.screen.bounds.width) ?? view.bounds.width
        let h = header.systemLayoutSizeFitting(
            CGSize(width: w, height: UIView.layoutFittingCompressedSize.height)
        ).height + 6

        container.frame = CGRect(x: 0, y: 0, width: w, height: h)
        header.frame = container.bounds
        tableView.tableHeaderView = container

        tableView.layoutIfNeeded()
    }

    private func bind() {
        viewModel.onReload = { [weak self] in
            self?.tableView.reloadData()
        }
        viewModel.onRowUpdate = { [weak self] indexPath in
            self?.tableView.reloadRows(at: [indexPath], with: .none)
        }
    }

    private func wire() {
        header.backButton.addTarget(self, action: #selector(close), for: .touchUpInside)
    }

    @objc private func close() { navigationController?.popViewController(animated: true) }
}

extension NotificationSettingsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: NotificationToggleCell.reuseID,
            for: indexPath
        ) as! NotificationToggleCell

        let item = viewModel.item(at: indexPath)
        cell.configure(title: item.title, isOn: item.isOn)
        cell.delegate = self
        return cell
    }
}

extension NotificationSettingsViewController: NotificationToggleCellDelegate {
    func toggleCell(_ cell: NotificationToggleCell, didChange value: Bool) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        viewModel.toggle(at: indexPath, to: value)
    }
}
