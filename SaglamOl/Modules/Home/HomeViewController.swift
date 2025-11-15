//
//  HomeViewController.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 06.10.25.
//

import UIKit
import SnapKit

final class HomeViewController: UIViewController {

    private let viewModel: HomeViewModeling

    private lazy var providerControl: UISegmentedControl = {
        $0.selectedSegmentIndex = 0
        $0.addTarget(self, action: #selector(providerChanged), for: .valueChanged)
        return $0
    }(UISegmentedControl(items: ["URLSession", "Alamofire"]))

    private lazy var tableView: UITableView = {
        $0.separatorStyle = .none
        $0.rowHeight = UITableView.automaticDimension
        $0.estimatedRowHeight = 200
        $0.translatesAutoresizingMaskIntoConstraints = false
        if #available(iOS 11.0, *) { $0.contentInsetAdjustmentBehavior = .never }
        $0.backgroundColor = .backgroundColorSignup
        $0.dataSource = self
        $0.delegate = self
        $0.register(HeaderTableViewCell.self, forCellReuseIdentifier: "HeaderTableViewCell")
        $0.register(AppointmentPickerCell.self, forCellReuseIdentifier: "AppointmentPickerCell")
        $0.register(DoctorListCell.self, forCellReuseIdentifier: DoctorListCell.reuseID)
        return $0
    }(UITableView(frame: .zero, style: .plain))

    init(viewModel: HomeViewModeling = HomeViewModel(
        apiAdapter: DoctorsAPIAdapter.shared,
        dataSource: .bundleFile(name: "doctors")
    )) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear

        navigationItem.titleView = providerControl

        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 88, right: 0)
        tableView.scrollIndicatorInsets = UIEdgeInsets(top: 8, left: 0, bottom: 88, right: 0)
        bind()
        viewModel.viewDidLoad()
    }

    private func bind() {
        viewModel.onReload = { [weak self] in self?.tableView.reloadData() }
        viewModel.onOpenSettings = { print("Open Settings") }
        viewModel.onOpenNotifications = { print("Open Notifications") }
        viewModel.onSearchRequested = { print("Search tapped") }

        viewModel.onSelectDoctor = { vm in
            print("Selected doctor: \(vm.name)")
        }

        viewModel.onBookAppointment = { day, time, note in
            let df = DateFormatter(); df.dateFormat = "yyyy-MM-dd"
            let tf = DateFormatter(); tf.dateFormat = "HH:mm"
            print("SEÇİM → Gün: \(df.string(from: day)), Saat: \(tf.string(from: time)), Qeyd: \(note)")
        }
    }

    @objc private func providerChanged(_ sender: UISegmentedControl) {
        let selected = DoctorsAPIProvider(rawValue: sender.selectedSegmentIndex) ?? .urlsession
        viewModel.switchNetworkProvider(selected)
    }

    private func openDoctorInfo(for indexPath: IndexPath) {
        let dto = viewModel.doctorDTO(at: indexPath)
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
        let vc = DoctorInfoViewController(viewModel: infoVM)
        if let nav = navigationController { nav.pushViewController(vc, animated: true) }
        else { present(vc, animated: true) }
    }

    private func openDoctorsList() {
        let dtos = viewModel.allDoctorDTOs()
        guard !dtos.isEmpty else {
            let alert = UIAlertController(title: "No Doctors", message: "Həkim siyahısı hazırda boşdur.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        let listVC = DoctorsViewController(dtos: dtos)
        if let nav = navigationController { nav.pushViewController(listVC, animated: true) }
        else { present(listVC, animated: true) }
    }

    func openFavorites() {
        let favs = viewModel.favoriteDTOs()
        if favs.isEmpty {
            let alert = UIAlertController(title: "No Favorites", message: "Hələ ki, ürək qoyduğun həkim yoxdur.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        let vc = FavoritesViewController(viewModel: viewModel)
        if let nav = navigationController { nav.pushViewController(vc, animated: true) }
        else { present(vc, animated: true) }
    }

    func sharedViewModel() -> HomeViewModeling {
        return viewModel
    }

    private func openNotificationSettings() {
        let vc = NotificationSettingsViewController()
        if let nav = navigationController { nav.pushViewController(vc, animated: true) }
        else { present(UINavigationController(rootViewController: vc), animated: true) }
    }

    private func openProfile() {
        let vc = ProfileViewController()
        if let nav = navigationController { nav.pushViewController(vc, animated: true) }
        else { present(UINavigationController(rootViewController: vc), animated: true) }
    }
}

extension HomeViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel.numberOfSections()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows(in: section)
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch viewModel.sectionType(for: indexPath.section) {
        case .header:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderTableViewCell", for: indexPath) as! HeaderTableViewCell
            cell.configure(
                name: viewModel.headerTitle(),
                avatar: ProfileStore.shared.avatarImage
            )
            cell.delegate = self
            return cell

        case .appointment:
            let cell = tableView.dequeueReusableCell(withIdentifier: "AppointmentPickerCell", for: indexPath) as! AppointmentPickerCell
            cell.delegate = self
            return cell
        case .doctor:
            let cell = tableView.dequeueReusableCell(withIdentifier: DoctorListCell.reuseID, for: indexPath) as! DoctorListCell
            cell.configure(with: viewModel.doctor(at: indexPath))
            cell.setSelectedCard(viewModel.isSelectedDoctor(at: indexPath))
            cell.actionDelegate = self
            return cell
        }
    }
}

extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if viewModel.sectionType(for: indexPath.section) == .doctor {
            viewModel.didSelectDoctor(at: indexPath)
        }
    }
}

extension HomeViewController: AppointmentPickerCellDelegate {
    func appointmentCell(_ cell: AppointmentPickerCell, didSelect date: Date, time: Date, note: String) {
        viewModel.appointmentSelected(day: date, time: time, note: note)
    }

    func appointmentCellDidSubmit(_ cell: AppointmentPickerCell, date: Date, time: Date, note: String) {
        let selectedIndex = viewModelSelectedRow()
        let dto = viewModel.doctorDTO(at: IndexPath(row: selectedIndex, section: 2))

        let item = ToDoItem(
            doctorID: dto.id,
            doctorName: dto.name,
            date: date,
            time: time,
            note: note
        )
        ToDoStore.shared.add(item)

        if let tab = self.tabBarController as? MainTabBarController {
            tab.selectTab(index: 3, animated: true)
        } else {
            self.tabBarController?.selectedIndex = 3
        }
    }

    private func viewModelSelectedRow() -> Int {
        for i in 0..<tableView.numberOfRows(inSection: 2) {
            if viewModel.isSelectedDoctor(at: IndexPath(row: i, section: 2)) { return i }
        }
        return 0
    }
}

extension HomeViewController: HeaderTableViewCellDelegate {
    func headerCellDidTapNotifications(_ cell: HeaderTableViewCell) { openNotificationSettings() }
    func headerCellDidTapSettings(_ cell: HeaderTableViewCell) { openProfile() }

    func headerCellDidTapSearch(_ cell: HeaderTableViewCell, query: String?) {
        if let q = query?.trimmingCharacters(in: .whitespacesAndNewlines), !q.isEmpty {
            viewModel.searchDoctors(matching: q)
        } else {
            viewModel.clearSearch()
        }
    }
    func headerCellDidTapDoctors(_ cell: HeaderTableViewCell) { openDoctorsList() }
    func headerCellDidTapFavorites(_ cell: HeaderTableViewCell) { openFavorites() }
}

extension HomeViewController: DoctorCardCellDelegate {
    func doctorCellDidTapLike(_ cell: DoctorListCell) {
        if let indexPath = tableView.indexPath(for: cell) { viewModel.toggleFavorite(at: indexPath) }
    }
    func doctorCellDidTapQuestion(_ cell: DoctorListCell) {
        if let indexPath = tableView.indexPath(for: cell) {
            openDoctorInfo(for: indexPath)
        }
    }
}

