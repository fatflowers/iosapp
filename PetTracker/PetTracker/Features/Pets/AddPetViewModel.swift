import SwiftUI
import Observation

@Observable
@MainActor
final class AddPetViewModel {
    var name: String = ""
    var selectedSpecies: PetSpecies? = nil
    var breed: String = ""
    var gender: PetGender? = nil
    var birthDate: Date = Date() {
        didSet {
            hasBirthDate = true
        }
    }
    var hasBirthDate: Bool = false

    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        selectedSpecies != nil
    }

    func createPet() -> Pet? {
        guard isValid, let species = selectedSpecies else { return nil }

        return Pet(
            name: name.trimmingCharacters(in: .whitespaces),
            species: species.rawValue,
            breed: breed.isEmpty ? nil : breed.trimmingCharacters(in: .whitespaces),
            gender: gender,
            birthDate: hasBirthDate ? birthDate : nil
        )
    }
}
