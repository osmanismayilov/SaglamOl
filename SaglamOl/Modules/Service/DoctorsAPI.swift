//
//  DoctorsAPI.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 27.10.25.
//

import Foundation
import UIKit
import Alamofire

enum DoctorsDataSource {
    case bundleFile(name: String, ext: String = "json")
    case remoteURL(String)
}

enum DoctorsAPIProvider: Int {
    case urlsession = 0
    case alamofire  = 1
}

protocol DoctorsAPI {
    func fetchDoctors(from source: DoctorsDataSource, completion: @escaping (Result<[DoctorDTO], Error>) -> Void)
}

final class DoctorsAPIAdapter: DoctorsAPI {
    static let shared = DoctorsAPIAdapter(provider: .urlsession)
    private var concrete: DoctorsAPI

    private init(provider: DoctorsAPIProvider) {
        switch provider {
        case .urlsession: self.concrete = URLSessionDoctorsService()
        case .alamofire:  self.concrete = AlamofireDoctorsService()
        }
    }

    func switchProvider(_ provider: DoctorsAPIProvider) {
        switch provider {
        case .urlsession: self.concrete = URLSessionDoctorsService()
        case .alamofire:  self.concrete = AlamofireDoctorsService()
        }
    }

    func fetchDoctors(from source: DoctorsDataSource, completion: @escaping (Result<[DoctorDTO], Error>) -> Void) {
        concrete.fetchDoctors(from: source, completion: completion)
    }
}

final class URLSessionDoctorsService: DoctorsAPI {
    func fetchDoctors(from source: DoctorsDataSource, completion: @escaping (Result<[DoctorDTO], Error>) -> Void) {
        switch source {
        case .bundleFile(let name, let ext):
            guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
                completion(.failure(NSError(domain: "Doctors", code: 404, userInfo: [NSLocalizedDescriptionKey: "File not found in bundle."])))
                return
            }
            do {
                let data = try Data(contentsOf: url)
                let items = try JSONDecoder().decode([DoctorDTO].self, from: data)
                completion(.success(items))
            } catch {
                completion(.failure(error))
            }

        case .remoteURL(let urlString):
            guard let url = URL(string: urlString) else {
                completion(.failure(NSError(domain: "Doctors", code: 400, userInfo: [NSLocalizedDescriptionKey: "Invalid URL."])))
                return
            }
            URLSession.shared.dataTask(with: url) { data, _, err in
                if let err = err { completion(.failure(err)); return }
                guard let data = data else {
                    completion(.failure(NSError(domain: "Doctors", code: -1, userInfo: [NSLocalizedDescriptionKey: "Empty response."])))
                    return
                }
                do {
                    let items = try JSONDecoder().decode([DoctorDTO].self, from: data)
                    completion(.success(items))
                } catch {
                    completion(.failure(error))
                }
            }.resume()
        }
    }
}

final class AlamofireDoctorsService: DoctorsAPI {
    func fetchDoctors(from source: DoctorsDataSource, completion: @escaping (Result<[DoctorDTO], Error>) -> Void) {
        switch source {
        case .bundleFile(let name, let ext):
            guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
                completion(.failure(NSError(domain: "Doctors", code: 404, userInfo: [NSLocalizedDescriptionKey: "File not found in bundle."])))
                return
            }
            do {
                let data = try Data(contentsOf: url)
                let items = try JSONDecoder().decode([DoctorDTO].self, from: data)
                completion(.success(items))
            } catch {
                completion(.failure(error))
            }

        case .remoteURL(let urlString):
            AF.request(urlString, method: .get)
                .validate()
                .responseDecodable(of: [DoctorDTO].self, queue: .global(qos: .userInitiated)) { response in
                    switch response.result {
                    case .success(let items):
                        DispatchQueue.main.async { completion(.success(items)) }
                    case .failure(let error):
                        DispatchQueue.main.async { completion(.failure(error)) }
                    }
                }
        }
    }
}

