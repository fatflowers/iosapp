import SwiftUI

struct PetListView: View {
    @Environment(PetService.self) private var petService
    @State private var viewModel = PetListViewModel()
    @State private var showingAddPet = false
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Good morning 👋")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(Color.appMutedForeground)
                        Text("My Pets")
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundStyle(Color.appForeground)
                            .tracking(-0.5)
                    }
                    Spacer()
                    Button {
                        // Notification placeholder
                    } label: {
                        Image(systemName: "bell")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.appForeground)
                            .frame(width: 44, height: 44)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.appCard)
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 16)

                // Search Bar
                HStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 16))
                        .foregroundStyle(Color.appMutedForeground)
                    TextField("Search pets...", text: $searchText)
                        .font(.system(size: 14))
                        .foregroundStyle(Color.appForeground)
                }
                .padding(.horizontal, 16)
                .frame(height: 48)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.appCard)
                )
                .padding(.horizontal, 24)

                // Content
                ScrollView {
                    VStack(spacing: 16) {
                        // Section Header
                        HStack {
                            Text("All pets")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(Color.appForeground)
                            Spacer()
                            Text("\(filteredPets.count) pets")
                                .font(.system(size: 13))
                                .foregroundStyle(Color.appMutedForeground)
                        }

                        if filteredPets.isEmpty && viewModel.pets.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "pawprint")
                                    .font(.system(size: 40))
                                    .foregroundStyle(Color.appMutedForeground)
                                Text("No pets yet")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundStyle(Color.appMutedForeground)
                                Button {
                                    showingAddPet = true
                                } label: {
                                    Text("Add Pet")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 24)
                                        .padding(.vertical, 12)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(Color.appPrimary)
                                        )
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 60)
                        } else {
                            ForEach(filteredPets) { pet in
                                NavigationLink(value: pet) {
                                    PetCardView(pet: pet)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 120)
                }
            }
            .background(Color.appBackground)
            .navigationBarHidden(true)
            .navigationDestination(for: Pet.self) { pet in
                PetDetailView(pet: pet)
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

    private var filteredPets: [Pet] {
        if searchText.isEmpty {
            return viewModel.pets
        }
        return viewModel.pets.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
                || $0.species.localizedCaseInsensitiveContains(searchText)
        }
    }
}

struct PetCardView: View {
    let pet: Pet

    private var avatarColor: Color {
        let colors: [Color] = [.petAvatarOrange, .petAvatarPurple, .petAvatarGreen]
        let index = abs(pet.name.hashValue) % colors.count
        return colors[index]
    }

    private var petEmoji: String {
        if let species = PetSpecies(rawValue: pet.species) {
            return species.emoji
        }
        let lowered = pet.species.lowercased()
        if lowered.contains("dog") { return "🐕" }
        if lowered.contains("cat") { return "🐈" }
        if lowered.contains("bird") { return "🐦" }
        if lowered.contains("fish") { return "🐟" }
        return "🐾"
    }

    var body: some View {
        HStack(spacing: 14) {
            // Avatar
            if let data = pet.avatarData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 56, height: 56)
                    .clipShape(RoundedRectangle(cornerRadius: 28))
            } else {
                Text(petEmoji)
                    .font(.system(size: 24))
                    .frame(width: 56, height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: 28)
                            .fill(avatarColor)
                    )
            }

            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(pet.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.appForeground)

                HStack(spacing: 4) {
                    Text(pet.species)
                    if let breed = pet.breed, !breed.isEmpty {
                        Text("·")
                        Text(breed)
                    }
                }
                .font(.system(size: 13))
                .foregroundStyle(Color.appMutedForeground)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundStyle(Color.appMutedForeground)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.appCard)
        )
    }
}
