//
//  DoctorViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 22.10.25.
//

import UIKit

final class DoctorViewModel {
    private(set) var doctor: Doctor

    let profileText: String
    let careerPathText: String
    let highlightsText: String
    let focusText: String
    let yearsExperience: Int

    init(doctor: Doctor,
         profileText: String,
         careerPathText: String,
         highlightsText: String,
         focusText: String,
         yearsExperience: Int = 15) {
        self.doctor = doctor
        self.profileText = profileText
        self.careerPathText = careerPathText
        self.highlightsText = highlightsText
        self.focusText = focusText
        self.yearsExperience = yearsExperience
    }

    convenience init(dto: DoctorDTO) {
        let doc = Doctor(
            prefix: "",
            name: dto.name,
            specialization: dto.specialization,
            image: nil,
            imageURL: dto.imageUrl
        )
        self.init(
            doctor: doc,
            profileText: dto.profile,
            careerPathText: dto.careerPath,
            highlightsText: dto.highlights,
            focusText: dto.specialization,
            yearsExperience: 15
        )
    }

    var displayName: String { doctor.prefix.isEmpty ? doctor.name : "\(doctor.prefix) \(doctor.name)" }
    var displaySpecialization: String { doctor.specialization }
    var displayImage: UIImage? { doctor.image ?? UIImage(named: "doctor_placeholder") }
    var avatarURL: String? { doctor.imageURL }
}

