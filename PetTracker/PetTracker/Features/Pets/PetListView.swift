import SwiftUI

struct PetListView: View {
    @Environment(PetService.self) private var petService
    @State private var viewModel = PetListViewModel()
    @State private var showingAddPet = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.pets.isEmpty {
                    EmptyStateView(
                        title: "No Pets Yet",
                        message: "Add your first pet to start tracking their activities.",
                        actionTitle: "Add Pet"
                    ) {
                        showingAddPet = true
                    }
                } else {
                    List {
                        ForEach(viewModel.pets) { pet in
                            NavigationLink(value: pet) {
                                PetRowView(pet: pet)
                            }
                        }
                        .onDelete { indexSet in
                            viewModel.delete(at: indexSet)
                        }
                    }
                }
            }
            .navigationTitle("My Pets")
            .navigationDestination(for: Pet.self) { pet in
                PetDetailView(pet: pet)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddPet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddPet) {
                AddPetView { pet in
                    viewModel.add(pet)
                }
            }
            .task {
                viewModel.inject(petService: petService)
                viewModel.loadPets()
            }
        }
    }
}

struct PetRowView: View {
    let pet: Pet

    var body: some View {
        HStack(spacing: 12) {
            PetAvatarView(imageData: pet.avatarData, size: 50)

            VStack(alignment: .leading, spacing: 4) {
                Text(pet.name)
                    .font(.headline)
                Text(pet.species)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
