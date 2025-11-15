//
//  DoctorDTO.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 27.10.25.
//

import Foundation

struct DoctorDTO: Sendable, Decodable {
    let id: String
    let name: String
    let specialization: String
    let profile: String
    let careerPath: String
    let highlights: String
    let imageUrl: String

    enum CodingKeys: String, CodingKey {
        case id, name, specialization, profile, careerPath, highlights, imageUrl
    }

    nonisolated init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.id             = try c.decode(String.self, forKey: .id)
        self.name           = try c.decode(String.self, forKey: .name)
        self.specialization = try c.decode(String.self, forKey: .specialization)
        self.profile        = try c.decode(String.self, forKey: .profile)
        self.careerPath     = try c.decode(String.self, forKey: .careerPath)
        self.highlights     = try c.decode(String.self, forKey: .highlights)
        self.imageUrl       = try c.decode(String.self, forKey: .imageUrl)
    }

    init(
        id: String,
        name: String,
        specialization: String,
        profile: String,
        careerPath: String,
        highlights: String,
        imageUrl: String
    ) {
        self.id = id
        self.name = name
        self.specialization = specialization
        self.profile = profile
        self.careerPath = careerPath
        self.highlights = highlights
        self.imageUrl = imageUrl
    }
}
