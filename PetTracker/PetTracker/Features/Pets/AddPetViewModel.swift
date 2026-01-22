import SwiftUI
import Observation

@Observable
@MainActor
final class AddPetViewModel {
    var name: String = ""
    var species: String = ""
    var breed: String = ""
    var birthDate: Date = Date()
    var hasBirthDate: Bool = false

    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !species.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func createPet() -> Pet? {
        guard isValid else { return nil }

        return Pet(
            name: name.trimmingCharacters(in: .whitespaces),
            species: species.trimmingCharacters(in: .whitespaces),
            breed: breed.isEmpty ? nil : breed.trimmingCharacters(in: .whitespaces),
            birthDate: hasBirthDate ? birthDate : nil
        )
    }
}
