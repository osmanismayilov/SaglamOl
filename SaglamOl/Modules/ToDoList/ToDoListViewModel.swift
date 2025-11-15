//
//  ToDoListViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 28.10.25.
//

import Foundation

final class ToDoListViewModel {
    enum Section: Hashable, @unchecked Sendable {
        case upcoming, done
        var title: String { self == .upcoming ? "Upcoming" : "Done" }
    }

    private(set) var sections: [Section] = [.upcoming, .done]
    private(set) var upcoming: [ToDoItem] = []
    private(set) var done: [ToDoItem] = []

    init() { rebuild() }

    func rebuild() {
        let all = ToDoStore.shared.items
        upcoming = all
            .filter { !$0.isDone }
            .sorted { $0.dateTime < $1.dateTime }
        done = all
            .filter { $0.isDone }
            .sorted { $0.dateTime > $1.dateTime }
    }
}

private extension ToDoItem {
    var dateTime: Date {
        let cal = Calendar.current
        var comps = cal.dateComponents([.year, .month, .day], from: date)
        let t = cal.dateComponents([.hour, .minute, .second], from: time)
        comps.hour = t.hour
        comps.minute = t.minute
        comps.second = t.second
        return cal.date(from: comps) ?? date
    }
}

