//
//  DoctorsViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 22.10.25.
//

import UIKit
import SnapKit

final class DoctorsViewController: UIViewController {

    private let dtos: [DoctorDTO]
    private var items: [DoctorCardViewModel] = []

    private let titleLabel = UILabel()
    private let backButton = UIButton(type: .system)
    private let tableView = UITableView(frame: .zero, style: .plain)

    init(dtos: [DoctorDTO]) {
        self.dtos = dtos
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        buildViewModels()
    }

    private func buildViewModels() {
        self.items = dtos.map {
            DoctorCardViewModel(
                name: $0.name,
                specialty: $0.specialization,
                ratingText: "5",
                reviewsText: "50",
                isFavorite: false,
                avatar: nil,
                avatarURL: $0.imageUrl
            )
        }
        tableView.reloadData()
    }

    private func setupUI() {
        view.backgroundColor = .white

        titleLabel.text = "Doctors"
        titleLabel.font = .systemFont(ofSize: 30, weight: .bold)
        titleLabel.textColor = .systemBlue

        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .systemBlue
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)

        view.addSubview(titleLabel)
        view.addSubview(backButton)

        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(DoctorListCell.self, forCellReuseIdentifier: DoctorListCell.reuseID)

        view.addSubview(tableView)

        tableView.contentInset.bottom = 88
        tableView.scrollIndicatorInsets.bottom = 88
    }

    private func setupConstraints() {
        backButton.snp.makeConstraints { make in
            make.left.equalTo(view.safeAreaLayoutGuide).offset(16)
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.width.height.equalTo(32)
        }

        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
        }

        tableView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(12)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }

    @objc private func backTapped() {
        if let nav = navigationController {
            nav.popViewController(animated: true)
        } else {
            dismiss(animated: true)
        }
    }

    private func openInfo(at index: Int) {
        guard dtos.indices.contains(index) else { return }
        let dto = dtos[index]
        let docVM = DoctorViewModel(dto: dto)
        let info = DoctorInfo(
            doctor: docVM.doctor,
            yearsExperience: docVM.yearsExperience,
            focusText: docVM.focusText,
            profile: docVM.profileText,
            careerPath: docVM.careerPathText,
            highlights: docVM.highlightsText
        )
        let infoVM = DoctorInfoViewModel(info: info)
        let infoVC = DoctorInfoViewController(viewModel: infoVM)
        navigationController?.pushViewController(infoVC, animated: true)
    }
}

// MARK: - TableView & Cell Delegate

extension DoctorsViewController: UITableViewDataSource, UITableViewDelegate, DoctorCardCellDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: DoctorListCell.reuseID,
            for: indexPath
        ) as? DoctorListCell else {
            return UITableViewCell()
        }

        cell.configure(with: items[indexPath.row], mode: .infoOnly)
        cell.setSelectedCard(false)
        cell.actionDelegate = self
        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        openInfo(at: indexPath.row)
    }

    // MARK: - DoctorCardCellDelegate

    func doctorCellDidTapLike(_ cell: DoctorListCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }

        // isFavorite toggle (əgər view modeldə var idisə)
        items[indexPath.row].isFavorite.toggle()

        tableView.reloadRows(at: [indexPath], with: .none)
    }

    func doctorCellDidTapQuestion(_ cell: DoctorListCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        openInfo(at: indexPath.row)
    }
}

