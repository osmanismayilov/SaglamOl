//
//  ToDo.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 28.10.25.
//

import Foundation

struct ToDoItem: Hashable, Identifiable, Codable {
    let id: UUID
    var doctorID: String
    var doctorName: String
    var date: Date
    var time: Date
    var note: String
    var isDone: Bool
    var createdAt: Date

    init(id: UUID = UUID(),
         doctorID: String,
         doctorName: String,
         date: Date,
         time: Date,
         note: String,
         isDone: Bool = false,
         createdAt: Date = Date()) {
        self.id = id
        self.doctorID = doctorID
        self.doctorName = doctorName
        self.date = date
        self.time = time
        self.note = note
        self.isDone = isDone
        self.createdAt = createdAt
    }
}

