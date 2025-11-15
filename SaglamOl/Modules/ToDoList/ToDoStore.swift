//
//  ToDoStore.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 28.10.25.
//

import Foundation

extension Notification.Name {
    static let toDoStoreDidChange = Notification.Name("toDoStoreDidChange")
}

final class ToDoStore {
    static let shared = ToDoStore()
    private let queue = DispatchQueue(label: "todo.store.queue", qos: .userInitiated)
    private let storageKey = "todo.items.v1"

    private(set) var items: [ToDoItem] = []

    private init() { load() }

    func add(_ item: ToDoItem) {
        queue.async {
            self.items.insert(item, at: 0)
            self.saveAndNotify()
        }
    }

    func update(_ item: ToDoItem) {
        queue.async {
            if let idx = self.items.firstIndex(where: { $0.id == item.id }) {
                self.items[idx] = item
                self.saveAndNotify()
            }
        }
    }

    func toggleDone(id: UUID) {
        queue.async {
            guard let idx = self.items.firstIndex(where: { $0.id == id }) else { return }
            self.items[idx].isDone.toggle()
            self.saveAndNotify()
        }
    }

    func delete(id: UUID) {
        queue.async {
            self.items.removeAll { $0.id == id }
            self.saveAndNotify()
        }
    }

    private func saveAndNotify() {
        do {
            let data = try JSONEncoder().encode(items)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("ToDo save error:", error)
        }

        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .toDoStoreDidChange, object: nil)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: storageKey) {
            do {
                items = try JSONDecoder().decode([ToDoItem].self, from: data)
            } catch {
                print("ToDo load error:", error)
            }
        }
    }
}

