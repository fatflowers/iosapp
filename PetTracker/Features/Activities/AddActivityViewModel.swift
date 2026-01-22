import SwiftUI
import Observation

@Observable
@MainActor
final class AddActivityViewModel {
    var selectedType: ActivityType = .feeding
    var timestamp: Date = Date()
    var note: String = ""

    func createActivity(for pet: Pet) -> ActivityRecord {
        ActivityRecord(
            type: selectedType,
            note: note.isEmpty ? nil : note.trimmingCharacters(in: .whitespaces),
            timestamp: timestamp,
            pet: pet
        )
    }
}
