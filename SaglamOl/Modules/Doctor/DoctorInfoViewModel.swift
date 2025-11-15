//
//  DoctorInfoViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 22.10.25.
//

import UIKit

final class DoctorInfoViewModel {
    private let info: DoctorInfo

    init(info: DoctorInfo) { self.info = info }

    var titleText: String { "Doctor Info" }
    var doctorImage: UIImage? { info.doctor.image ?? UIImage(named: "doctor_placeholder") }

    var doctorImageURL: String? { info.doctor.imageURL }

    var yearsExperienceText: String { "\(info.yearsExperience) years\nexperience" }
    var focusText: String { info.focusText }

    var nameText: String { info.doctor.prefix.isEmpty ? info.doctor.name : "\(info.doctor.prefix) \(info.doctor.name)" }
    var specializationText: String { info.doctor.specialization }

    var profileTitle: String { "Profile" }
    var profileBody: String { info.profile }

    var careerTitle: String { "Career Path" }
    var careerBody: String { info.careerPath }

    var highlightsTitle: String { "Highlights" }
    var highlightsBody: String { info.highlights }
}
