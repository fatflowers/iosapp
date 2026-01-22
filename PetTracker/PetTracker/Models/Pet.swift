import SwiftData
import Foundation

@Model
final class Pet {
    var id: UUID
    var name: String
    var species: String
    var breed: String?
    var birthDate: Date?
    var avatarData: Data?
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \ActivityRecord.pet)
    var activities: [ActivityRecord] = []

    init(
        name: String,
        species: String,
        breed: String? = nil,
        birthDate: Date? = nil,
        avatarData: Data? = nil
    ) {
        self.id = UUID()
        self.name = name
        self.species = species
        self.breed = breed
        self.birthDate = birthDate
        self.avatarData = avatarData
        self.createdAt = Date()
    }
}
