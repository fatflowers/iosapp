import SwiftData
import Foundation

@Model
final class ActivityRecord {
    var id: UUID
    var type: ActivityType
    var note: String?
    var timestamp: Date
    var createdAt: Date

    var pet: Pet?

    init(
        type: ActivityType,
        note: String? = nil,
        timestamp: Date = Date(),
        pet: Pet
    ) {
        self.id = UUID()
        self.type = type
        self.note = note
        self.timestamp = timestamp
        self.createdAt = Date()
        self.pet = pet
    }
}

enum ActivityType: String, Codable, CaseIterable {
    case feeding = "feeding"
    case walking = "walking"
    case medication = "medication"
    case grooming = "grooming"
    case veterinary = "veterinary"
    case play = "play"
    case other = "other"

    var displayName: String {
        switch self {
        case .feeding: return "Feeding"
        case .walking: return "Walking"
        case .medication: return "Medication"
        case .grooming: return "Grooming"
        case .veterinary: return "Veterinary"
        case .play: return "Play"
        case .other: return "Other"
        }
    }

    var iconName: String {
        switch self {
        case .feeding: return "fork.knife"
        case .walking: return "figure.walk"
        case .medication: return "pill"
        case .grooming: return "scissors"
        case .veterinary: return "cross.case"
        case .play: return "tennisball"
        case .other: return "ellipsis.circle"
        }
    }
}
