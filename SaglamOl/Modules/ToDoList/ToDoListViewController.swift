//
//  ToDoListViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 28.10.25.
//

import UIKit
import SnapKit

final class ToDoListViewController: UIViewController {

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private var dataSource: UITableViewDiffableDataSource<ToDoListViewModel.Section, ToDoItem>!
    private let vm = ToDoListViewModel()
    private let emptyStateView = UIView()
    private let emptyLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My To-Do"
        view.backgroundColor = .systemBackground
        setupUI()
        setupEmptyState()
        setupDS()
        applySnapshot(animated: false)

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(storeChanged),
            name: .toDoStoreDidChange,
            object: nil
        )
    }

    private func setupUI() {
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalToSuperview() }
        tableView.register(ToDoCell.self, forCellReuseIdentifier: "ToDoCell")
        tableView.delegate = self
    }

    private func setupEmptyState() {
        view.addSubview(emptyStateView)
        emptyStateView.addSubview(emptyLabel)

        emptyLabel.text = "No appointments yet"
        emptyLabel.font = .systemFont(ofSize: 16, weight: .regular)
        emptyLabel.textColor = .secondaryLabel
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0

        emptyStateView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(40)
        }

        emptyLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        emptyStateView.isHidden = true
    }

    private func setupDS() {
        dataSource = UITableViewDiffableDataSource<ToDoListViewModel.Section, ToDoItem>(
            tableView: tableView
        ) { (table: UITableView, indexPath: IndexPath, item: ToDoItem) -> UITableViewCell in
            let cell = table.dequeueReusableCell(withIdentifier: "ToDoCell", for: indexPath) as! ToDoCell
            cell.configure(with: item)
            cell.onToggle = {
                ToDoStore.shared.toggleDone(id: item.id)
            }
            return cell
        }
        dataSource.defaultRowAnimation = .fade
    }

    private func applySnapshot(animated: Bool) {
        vm.rebuild()
        var snap = NSDiffableDataSourceSnapshot<ToDoListViewModel.Section, ToDoItem>()
        snap.appendSections(vm.sections)
        snap.appendItems(vm.upcoming, toSection: .upcoming)
        snap.appendItems(vm.done, toSection: .done)
        dataSource.apply(snap, animatingDifferences: animated)

        let isEmpty = vm.upcoming.isEmpty && vm.done.isEmpty
        emptyStateView.isHidden = !isEmpty
        tableView.isHidden = isEmpty
    }

    @objc private func storeChanged() {
        applySnapshot(animated: true)
    }
}

extension ToDoListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        let sections = dataSource.snapshot().sectionIdentifiers
        guard section < sections.count else { return nil }
        return sections[section].title
    }

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        guard let item = dataSource.itemIdentifier(for: indexPath) else { return nil }

        let done = UIContextualAction(style: .normal,
                                      title: item.isDone ? "Undone" : "Done") { _, _, cb in
            ToDoStore.shared.toggleDone(id: item.id)
            cb(true)
        }
        done.backgroundColor = .systemBlue

        let delete = UIContextualAction(style: .destructive,
                                        title: "Delete") { _, _, cb in
            ToDoStore.shared.delete(id: item.id)
            cb(true)
        }

        let edit = UIContextualAction(style: .normal,
                                      title: "Edit") { [weak self] _, _, cb in
            self?.presentEditAlert(item: item)
            cb(true)
        }
        edit.backgroundColor = .systemOrange

        return UISwipeActionsConfiguration(actions: [delete, edit, done])
    }

    private func presentEditAlert(item: ToDoItem) {
        let alert = UIAlertController(title: "Edit Note", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.text = item.note }
        alert.addAction(.init(title: "Cancel", style: .cancel))
        alert.addAction(.init(title: "Save", style: .default, handler: { _ in
            var edited = item
            edited.note = alert.textFields?.first?.text ?? ""
            ToDoStore.shared.update(edited)
        }))
        present(alert, animated: true)
    }
}

