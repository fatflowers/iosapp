import SwiftData
import Foundation
import Observation

@Observable
@MainActor
final class ActivityService {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() throws -> [ActivityRecord] {
        let descriptor = FetchDescriptor<ActivityRecord>(
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }

    func fetchAll(for pet: Pet) throws -> [ActivityRecord] {
        let petId = pet.id
        let descriptor = FetchDescriptor<ActivityRecord>(
            predicate: #Predicate { $0.pet?.id == petId },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }

    func fetchRecent(for pet: Pet, limit: Int = 10) throws -> [ActivityRecord] {
        let petId = pet.id
        var descriptor = FetchDescriptor<ActivityRecord>(
            predicate: #Predicate { $0.pet?.id == petId },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        descriptor.fetchLimit = limit
        return try modelContext.fetch(descriptor)
    }

    func add(_ activity: ActivityRecord) throws {
        modelContext.insert(activity)
        try modelContext.save()
    }

    func delete(_ activity: ActivityRecord) throws {
        modelContext.delete(activity)
        try modelContext.save()
    }

    func save() throws {
        try modelContext.save()
    }
}
