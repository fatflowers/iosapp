import SwiftData
import Foundation

@Model
final class Pet {
    var id: UUID
    var name: String
    var species: String
    var breed: String?
    var gender: PetGender?
    var birthDate: Date?
    var avatarData: Data?
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \ActivityRecord.pet)
    var activities: [ActivityRecord] = []

    init(
        name: String,
        species: String,
        breed: String? = nil,
        gender: PetGender? = nil,
        birthDate: Date? = nil,
        avatarData: Data? = nil
    ) {
        self.id = UUID()
        self.name = name
        self.species = species
        self.breed = breed
        self.gender = gender
        self.birthDate = birthDate
        self.avatarData = avatarData
        self.createdAt = Date()
    }
}

enum PetGender: String, Codable, CaseIterable {
    case male = "male"
    case female = "female"

    var displayName: String {
        switch self {
        case .male: return "Male"
        case .female: return "Female"
        }
    }
}

enum PetSpecies: String, CaseIterable {
    case dog = "Dog"
    case cat = "Cat"
    case bird = "Bird"
    case fish = "Fish"
    case other = "Other"

    var emoji: String {
        switch self {
        case .dog: return "🐕"
        case .cat: return "🐈"
        case .bird: return "🐦"
        case .fish: return "🐟"
        case .other: return "🐾"
        }
    }
}
