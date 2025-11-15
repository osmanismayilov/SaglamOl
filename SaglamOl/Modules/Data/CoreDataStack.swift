//
//  Untitled.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 12.11.25.
//

import CoreData

enum CD {
    static let modelName = "User"
}

final class CoreDataStack {
    static let shared = CoreDataStack()
    private init() {}

    lazy var container: NSPersistentContainer = {
        let c = NSPersistentContainer(name: CD.modelName)
        c.loadPersistentStores { _, err in
            if let err = err { fatalError("Persistent store error: \(err)") }
        }
        c.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        return c
    }()

    var context: NSManagedObjectContext { container.viewContext }

    func saveIfNeeded() {
        let ctx = context
        if ctx.hasChanges {
            do { try ctx.save() } catch { print("CoreData save error:", error) }
        }
    }
}
