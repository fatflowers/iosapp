import SwiftData
import Foundation
import Observation

@Observable
@MainActor
final class PetService {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() throws -> [Pet] {
        let descriptor = FetchDescriptor<Pet>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        return try modelContext.fetch(descriptor)
    }

    func fetch(by id: UUID) throws -> Pet? {
        let descriptor = FetchDescriptor<Pet>(predicate: #Predicate { $0.id == id })
        return try modelContext.fetch(descriptor).first
    }

    func add(_ pet: Pet) throws {
        modelContext.insert(pet)
        try modelContext.save()
    }

    func delete(_ pet: Pet) throws {
        modelContext.delete(pet)
        try modelContext.save()
    }

    func save() throws {
        try modelContext.save()
    }
}
