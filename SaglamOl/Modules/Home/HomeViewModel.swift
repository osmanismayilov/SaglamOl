//
//  HomeViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 15.10.25.
//

import Foundation
import UIKit

protocol HomeViewModeling: AnyObject {
    var onReload: (() -> Void)? { get set }
    var onOpenSettings: (() -> Void)? { get set }
    var onOpenNotifications: (() -> Void)? { get set }
    var onSearchRequested: (() -> Void)? { get set }
    var onSelectDoctor: ((DoctorCardViewModel) -> Void)? { get set }
    var onBookAppointment: ((Date, Date, String) -> Void)? { get set }
    
    func viewDidLoad()
    
    func numberOfSections() -> Int
    func numberOfRows(in section: Int) -> Int
    func sectionType(for section: Int) -> HomeViewModel.Section
    func headerTitle() -> String
    func doctor(at indexPath: IndexPath) -> DoctorCardViewModel
    func isSelectedDoctor(at indexPath: IndexPath) -> Bool
    
    func didTapSettings()
    func didTapNotifications()
    func didTapSearch()
    func didSelectDoctor(at indexPath: IndexPath)
    func toggleFavorite(at indexPath: IndexPath)
    func appointmentSelected(day: Date, time: Date, note: String)
    
    func searchDoctors(matching query: String)
    func clearSearch()
    
    func switchNetworkProvider(_ provider: DoctorsAPIProvider)
    
    func doctorDTO(at indexPath: IndexPath) -> DoctorDTO
    func allDoctorDTOs() -> [DoctorDTO]
    
    func favoriteDTOs() -> [DoctorDTO]
    func toggleFavoriteByID(_ id: String)
    func isFavorite(id: String) -> Bool
}

final class HomeViewModel: HomeViewModeling {
    
    enum Section: Int, CaseIterable { case header, appointment, doctor }
    
    var onReload: (() -> Void)?
    var onOpenSettings: (() -> Void)?
    var onOpenNotifications: (() -> Void)?
    var onSearchRequested: (() -> Void)?
    var onSelectDoctor: ((DoctorCardViewModel) -> Void)?
    var onBookAppointment: ((Date, Date, String) -> Void)?
    
    private var headerName = "Welcome"
    private var profileObserver: NSObjectProtocol?
    private var doctors: [DoctorCardViewModel] = []
    private var selectedDoctorRow: Int = 0
    
    private var doctorDTOs: [DoctorDTO] = []
    private var allDoctorDTOStorage: [DoctorDTO] = []
    private var idToIndex: [String: Int] = [:]
    
    private var favoriteIDs: Set<String> = [] {
        didSet { saveFavorites() }
    }
    private let favoritesDefaultsKey = "HomeViewModel.favoriteIDs"
    
    private let dataSource: DoctorsDataSource
    private let adapter: DoctorsAPIAdapter
    
    init(
        apiAdapter: DoctorsAPIAdapter = DoctorsAPIAdapter.shared,
        dataSource: DoctorsDataSource = .bundleFile(name: "doctors")
    ) {
        self.adapter = apiAdapter
        self.dataSource = dataSource
    }
    
    func viewDidLoad() {
        loadFavorites()
        observeProfile()
        fetch()
    }
    
    private func observeProfile() {
        let p = ProfileStore.shared.data
        headerName = p.fullName.isEmpty ? "Welcome" : p.fullName
        
        profileObserver = NotificationCenter.default.addObserver(
            forName: ProfileStore.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            guard let self else { return }
            let profile = ProfileStore.shared.data
            self.headerName = profile.fullName.isEmpty ? "Welcome" : profile.fullName
            self.onReload?()
        }
    }
    
    deinit {
        if let o = profileObserver {
            NotificationCenter.default.removeObserver(o)
        }
    }
    
    private func loadFavorites() {
        if let saved = UserDefaults.standard.array(forKey: favoritesDefaultsKey) as? [String] {
            favoriteIDs = Set(saved)
        }
    }
    
    private func saveFavorites() {
        let ids = Array(favoriteIDs)
        UserDefaults.standard.set(ids, forKey: favoritesDefaultsKey)
    }
    
    private func fetch() {
        adapter.fetchDoctors(from: dataSource) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let items):
                self.allDoctorDTOStorage = items
                self.doctorDTOs = items
                self.idToIndex = Dictionary(uniqueKeysWithValues: items.enumerated().map { ($1.id, $0) })
                
                self.doctors = self.doctorDTOs.map {
                    DoctorCardViewModel(
                        name: $0.name,
                        specialty: $0.specialization,
                        ratingText: "5",
                        reviewsText: "50",
                        isFavorite: self.favoriteIDs.contains($0.id),
                        avatar: nil,
                        avatarURL: $0.imageUrl
                    )
                }
                self.selectedDoctorRow = 0
                self.onReload?()
                
            case .failure(let error):
                print("Doctors fetch error:", error)
                self.doctorDTOs = []
                self.doctors = []
                self.idToIndex = [:]
                self.onReload?()
            }
        }
    }
    
    func numberOfSections() -> Int { Section.allCases.count }
    
    func numberOfRows(in section: Int) -> Int {
        guard let sec = Section(rawValue: section) else { return 0 }
        switch sec {
        case .header: return 1
        case .appointment: return 1
        case .doctor: return doctors.count
        }
    }
    
    func sectionType(for section: Int) -> Section {
        Section(rawValue: section)!
    }
    
    func headerTitle() -> String { headerName }
    
    func doctor(at indexPath: IndexPath) -> DoctorCardViewModel {
        doctors[indexPath.row]
    }
    
    func isSelectedDoctor(at indexPath: IndexPath) -> Bool {
        indexPath.row == selectedDoctorRow
    }
    
    func didTapSettings() { onOpenSettings?() }
    func didTapNotifications() { onOpenNotifications?() }
    func didTapSearch() { onSearchRequested?() }
    
    func didSelectDoctor(at indexPath: IndexPath) {
        selectedDoctorRow = indexPath.row
        onReload?()
        onSelectDoctor?(doctors[indexPath.row])
    }
    
    func toggleFavorite(at indexPath: IndexPath) {
        guard doctors.indices.contains(indexPath.row),
              doctorDTOs.indices.contains(indexPath.row) else { return }
        
        let id = doctorDTOs[indexPath.row].id
        if favoriteIDs.contains(id) {
            favoriteIDs.remove(id)
        } else {
            favoriteIDs.insert(id)
        }
        doctors[indexPath.row].isFavorite = favoriteIDs.contains(id)
        onReload?()
    }
    
    func toggleFavoriteByID(_ id: String) {
        if favoriteIDs.contains(id) {
            favoriteIDs.remove(id)
        } else {
            favoriteIDs.insert(id)
        }
        
        if let idx = idToIndex[id], doctors.indices.contains(idx) {
            doctors[idx].isFavorite = favoriteIDs.contains(id)
            onReload?()
        }
    }
    
    func isFavorite(id: String) -> Bool {
        favoriteIDs.contains(id)
    }
    
    func appointmentSelected(day: Date, time: Date, note: String) {
        onBookAppointment?(day, time, note)
    }
    
    func searchDoctors(matching query: String) {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else {
            clearSearch()
            return
        }
        
        doctorDTOs = allDoctorDTOStorage.filter { dto in
            dto.name.lowercased().contains(q) ||
            dto.specialization.lowercased().contains(q)
        }
        
        doctors = doctorDTOs.map {
            DoctorCardViewModel(
                name: $0.name,
                specialty: $0.specialization,
                ratingText: "5",
                reviewsText: "50",
                isFavorite: favoriteIDs.contains($0.id),
                avatar: nil,
                avatarURL: $0.imageUrl
            )
        }
        selectedDoctorRow = 0
        onReload?()
    }
    
    func clearSearch() {
        doctorDTOs = allDoctorDTOStorage
        doctors = doctorDTOs.map {
            DoctorCardViewModel(
                name: $0.name,
                specialty: $0.specialization,
                ratingText: "5",
                reviewsText: "50",
                isFavorite: favoriteIDs.contains($0.id),
                avatar: nil,
                avatarURL: $0.imageUrl
            )
        }
        selectedDoctorRow = 0
        onReload?()
    }
    
    func switchNetworkProvider(_ provider: DoctorsAPIProvider) {
        adapter.switchProvider(provider)
        fetch()
    }
    
    func doctorDTO(at indexPath: IndexPath) -> DoctorDTO {
        guard doctorDTOs.indices.contains(indexPath.row) else {
            assertionFailure("doctorDTO index out of bounds")
            return DoctorDTO(
                id: "",
                name: "",
                specialization: "",
                profile: "",
                careerPath: "",
                highlights: "",
                imageUrl: ""
            )
        }
        return doctorDTOs[indexPath.row]
    }
    
    func allDoctorDTOs() -> [DoctorDTO] { doctorDTOs }
    
    func favoriteDTOs() -> [DoctorDTO] {
        allDoctorDTOStorage.filter { favoriteIDs.contains($0.id) }
    }
}

