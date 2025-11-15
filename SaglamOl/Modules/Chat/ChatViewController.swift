//
//  ChatViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 08.11.25.
//

import UIKit
import Combine

final class ChatViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UITextViewDelegate {
    private let tableView = UITableView()
    private let inputBar = UIView()
    private let inputTextView = UITextView()
    private let sendButton = UIButton(type: .system)

    private let viewModel: ChatViewModel

    init(viewModel: ChatViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = "ChatGPT"
        tabBarItem = UITabBarItem(title: "Chat", image: UIImage(systemName: "bubble.left.and.bubble.right"), selectedImage: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        tableView.register(MessageCell.self, forCellReuseIdentifier: MessageCell.reuseID)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.keyboardDismissMode = .interactive
        tableView.translatesAutoresizingMaskIntoConstraints = false

        inputBar.backgroundColor = .secondarySystemBackground
        inputBar.translatesAutoresizingMaskIntoConstraints = false

        inputTextView.font = .systemFont(ofSize: 16)
        inputTextView.isScrollEnabled = false
        inputTextView.layer.cornerRadius = 12
        inputTextView.backgroundColor = .systemBackground
        inputTextView.textContainerInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        inputTextView.delegate = self
        inputTextView.translatesAutoresizingMaskIntoConstraints = false

        sendButton.setTitle("Göndər", for: .normal)
        sendButton.addTarget(self, action: #selector(sendTapped), for: .touchUpInside)
        sendButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(tableView)
        view.addSubview(inputBar)
        inputBar.addSubview(inputTextView)
        inputBar.addSubview(sendButton)

        let guide = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: guide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: guide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: guide.trailingAnchor),

            inputBar.topAnchor.constraint(equalTo: tableView.bottomAnchor),
            inputBar.leadingAnchor.constraint(equalTo: guide.leadingAnchor),
            inputBar.trailingAnchor.constraint(equalTo: guide.trailingAnchor),
            inputBar.bottomAnchor.constraint(equalTo: guide.bottomAnchor),

            inputTextView.topAnchor.constraint(equalTo: inputBar.topAnchor, constant: 8),
            inputTextView.leadingAnchor.constraint(equalTo: inputBar.leadingAnchor, constant: 12),
            inputTextView.bottomAnchor.constraint(equalTo: inputBar.bottomAnchor, constant: -8),

            sendButton.leadingAnchor.constraint(equalTo: inputTextView.trailingAnchor, constant: 8),
            sendButton.trailingAnchor.constraint(equalTo: inputBar.trailingAnchor, constant: -12),
            sendButton.centerYAnchor.constraint(equalTo: inputTextView.centerYAnchor),
            sendButton.widthAnchor.constraint(equalToConstant: 72)
        ])

        tableView.bottomAnchor.constraint(equalTo: inputBar.topAnchor).isActive = true

        viewModel.$messages.sinkOnMain { [weak self] _ in
            self?.tableView.reloadData()
            self?.scrollToBottom(animated: true)
        }
    }

    @objc private func sendTapped() {
        let text = inputTextView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard text.isEmpty == false else { return }
        inputTextView.text = ""
        viewModel.sendUser(text)
    }

    private func scrollToBottom(animated: Bool) {
        let row = max(0, viewModel.messages.count - 1)
        let index = IndexPath(row: row, section: 0)
        tableView.scrollToRow(at: index, at: .bottom, animated: animated)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.messages.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MessageCell.reuseID, for: indexPath) as! MessageCell
        cell.configure(with: viewModel.messages[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
}

extension Published.Publisher {
    func sinkOnMain(_ receive: @escaping (Output) -> Void) {
        _ = self.receive(on: DispatchQueue.main).sink { _ in } receiveValue: { value in receive(value) }
    }
}
