import SwiftUI

struct AddPetView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddPetViewModel()

    let onSave: (Pet) -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appMutedForeground)

                    Spacer()

                    Text("Add Pet")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.appForeground)

                    Spacer()

                    Text("Cancel")
                        .font(.system(size: 14, weight: .medium))
                        .hidden()
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 16)

                ScrollView {
                    VStack(spacing: 0) {
                        // Avatar Section
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .fill(Color.appSecondary)
                                    .frame(width: 96, height: 96)
                                Image(systemName: "camera")
                                    .font(.system(size: 24))
                                    .foregroundStyle(Color.appMutedForeground)
                            }
                            Text("Add photo")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(Color.appPrimary)
                        }
                        .padding(.vertical, 16)

                        // Form
                        VStack(spacing: 20) {
                            // Name
                            FormField(label: "Name") {
                                TextField("Enter pet name", text: $viewModel.name)
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color.appForeground)
                                    .padding(.horizontal, 16)
                                    .frame(height: 48)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.appCard)
                                    )
                            }

                            // Pet Type
                            FormField(label: "Pet type") {
                                HStack(spacing: 12) {
                                    ForEach(PetSpecies.allCases, id: \.self) { species in
                                        SpeciesChip(
                                            species: species,
                                            isSelected: viewModel.selectedSpecies == species
                                        ) {
                                            viewModel.selectedSpecies = species
                                        }
                                    }
                                }
                            }

                            // Breed
                            FormField(label: "Breed") {
                                HStack {
                                    TextField("Select breed", text: $viewModel.breed)
                                        .font(.system(size: 14))
                                        .foregroundStyle(Color.appForeground)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12))
                                        .foregroundStyle(Color.appMutedForeground)
                                }
                                .padding(.horizontal, 16)
                                .frame(height: 48)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.appCard)
                                )
                            }

                            // Birthday
                            FormField(label: "Birthday") {
                                HStack {
                                    DatePicker(
                                        "",
                                        selection: $viewModel.birthDate,
                                        displayedComponents: .date
                                    )
                                    .labelsHidden()
                                    Spacer()
                                }
                                .padding(.horizontal, 16)
                                .frame(height: 48)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.appCard)
                                )
                            }

                            // Gender
                            FormField(label: "Gender") {
                                HStack(spacing: 12) {
                                    GenderChip(
                                        label: "Male",
                                        isSelected: viewModel.gender == .male
                                    ) {
                                        viewModel.gender = .male
                                    }
                                    GenderChip(
                                        label: "Female",
                                        isSelected: viewModel.gender == .female
                                    ) {
                                        viewModel.gender = .female
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 8)
                    }
                    .padding(.bottom, 100)
                }

                // Save Button
                VStack {
                    Button {
                        if let pet = viewModel.createPet() {
                            onSave(pet)
                            dismiss()
                        }
                    } label: {
                        Text("Save Pet")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(viewModel.isValid ? Color.appPrimary : Color.appPrimary.opacity(0.5))
                            )
                    }
                    .disabled(!viewModel.isValid)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
            .background(Color.appBackground)
            .navigationBarHidden(true)
        }
    }
}

struct FormField<Content: View>: View {
    let label: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color.appForeground)
            content
        }
    }
}

struct SpeciesChip: View {
    let species: PetSpecies
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(species.emoji)
                    .font(.system(size: 20))
                Text(species.rawValue)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(isSelected ? .white : Color.appForeground)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.appPrimary : Color.appCard)
            )
        }
        .buttonStyle(.plain)
    }
}

struct GenderChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(isSelected ? .white : Color.appForeground)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isSelected ? Color.appPrimary : Color.appCard)
                )
        }
        .buttonStyle(.plain)
    }
}
