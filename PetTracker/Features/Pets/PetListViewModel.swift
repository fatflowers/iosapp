import SwiftUI
import Observation

@Observable
@MainActor
final class PetListViewModel {
    var pets: [Pet] = []
    var errorMessage: String?

    @ObservationIgnored
    private var petService: PetService?

    func loadPets() {
        guard let service = petService else { return }
        do {
            pets = try service.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func add(_ pet: Pet) {
        guard let service = petService else { return }
        do {
            try service.add(pet)
            loadPets()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func delete(at indexSet: IndexSet) {
        guard let service = petService else { return }
        for index in indexSet {
            let pet = pets[index]
            do {
                try service.delete(pet)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
        loadPets()
    }

    func inject(petService: PetService) {
        self.petService = petService
    }
}
