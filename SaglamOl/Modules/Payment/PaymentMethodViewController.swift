//
//  PaymentMethodViewController.swift.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import UIKit
import SnapKit

final class PaymentMethodViewController: UIViewController {
    
    private let header = PMHeaderView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let vm = PaymentMethodViewModel()
    
    private let payButton: UIButton = {
        $0.setTitle("Pay", for: .normal)
        $0.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        $0.layer.cornerRadius = 24
        $0.applyPrimary(enabled: false)
        return $0
    }(UIButton(type: .system))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.bg
        
        setupHeader()
        setupTable()
        bindVM()
        setupPayButton()
    }
    
    private func setupHeader() {
        view.addSubview(header)
        header.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(4)
            make.leading.trailing.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        header.backButton.addTarget(self, action: #selector(tapBack), for: .touchUpInside)
    }
    
    private func setupTable() {
        view.addSubview(tableView)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.showsVerticalScrollIndicator = false
        
        tableView.register(PaymentOptionCell.self, forCellReuseIdentifier: PaymentOptionCell.reuseID)
        
        tableView.dataSource = self
        tableView.delegate   = self
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(header.snp.bottom).offset(12)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
    
    private func setupPayButton() {
        view.addSubview(payButton)
        payButton.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(12)
            make.height.equalTo(56)
        }
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 80, right: 0)
    }

    private func bindVM() {
        vm.onUpdate = { [weak self] in self?.tableView.reloadData() }
        vm.onSelectionChange = { [weak self] hasSelection in
            self?.payButton.applyPrimary(enabled: hasSelection)
        }
        vm.onAddCard = { [weak self] in
            let vc = AddCardViewController()
            vc.onSaved = { [weak self] card in
                self?.vm.add(card: card)
                self?.navigationController?.popViewController(animated: true)
            }
            self?.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @objc private func tapBack() {
        navigationController?.popViewController(animated: true)
    }
}

extension PaymentMethodViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        vm.numberOfSections()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        vm.numberOfRows(in: section)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PaymentOptionCell.reuseID, for: indexPath) as! PaymentOptionCell
        let item = vm.item(at: indexPath)

        let isSelected: Bool = {
            switch (item.kind, vm.selected) {
            case (.savedCard(let id), .card(let c)):      return c.id == id
            case (.applePay, .option(.applePay)):         return true
            case (.paypal, .option(.paypal)):             return true
            case (.googlePlay, .option(.googlePlay)):     return true
            default: return false
            }
        }()

        cell.configure(with: item, selected: isSelected)
        return cell
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        PaymentSectionHeaderView(title: vm.title(for: section))
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 36 }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        vm.select(at: indexPath)
    }
}
