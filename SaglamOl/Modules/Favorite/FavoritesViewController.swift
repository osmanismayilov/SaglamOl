//
//  FavoritesViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 27.10.25.
//

import UIKit
import SnapKit

final class FavoritesViewController: UIViewController {

    private let viewModel: HomeViewModeling
    private var dtos: [DoctorDTO] = []

    private let titleLabel = UILabel()
    private let backButton = UIButton(type: .system)
    private let tableView = UITableView(frame: .zero, style: .plain)

    init(viewModel: HomeViewModeling) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()

        if viewModel.onReload == nil {
            viewModel.onReload = { [weak self] in
                self?.reloadData()
            }
            viewModel.viewDidLoad()
        }

        reloadData()
    }

    private func reloadData() {
        dtos = viewModel.favoriteDTOs()
        tableView.reloadData()
    }

    private func setupUI() {
        view.backgroundColor = .white

        titleLabel.text = "Favorites"
        titleLabel.font = .systemFont(ofSize: 30, weight: .bold)
        titleLabel.textColor = .systemBlue

        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .systemBlue
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)

        view.addSubview(titleLabel)
        view.addSubview(backButton)

        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.register(DoctorListCell.self, forCellReuseIdentifier: DoctorListCell.reuseID)
        tableView.dataSource = self
        tableView.delegate = self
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

extension FavoritesViewController: UITableViewDataSource, UITableViewDelegate, DoctorCardCellDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        dtos.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: DoctorListCell.reuseID,
            for: indexPath
        ) as! DoctorListCell

        let dto = dtos[indexPath.row]
        let vm = DoctorCardViewModel(
            name: dto.name,
            specialty: dto.specialization,
            ratingText: "5",
            reviewsText: "50",
            isFavorite: true,
            avatar: nil,
            avatarURL: dto.imageUrl
        )
        cell.configure(with: vm)
        cell.setSelectedCard(false)
        cell.actionDelegate = self
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) { }

    func doctorCellDidTapLike(_ cell: DoctorListCell) {
        guard let ip = tableView.indexPath(for: cell) else { return }
        let dto = dtos[ip.row]

        viewModel.toggleFavoriteByID(dto.id)

        dtos.remove(at: ip.row)
        tableView.deleteRows(at: [ip], with: .automatic)

        if dtos.isEmpty {
            backTapped()
        }
    }

    func doctorCellDidTapQuestion(_ cell: DoctorListCell) {
        if let ip = tableView.indexPath(for: cell) {
            openInfo(at: ip.row)
        }
    }
}

