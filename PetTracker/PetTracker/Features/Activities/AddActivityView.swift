import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddActivityViewModel()

    let pet: Pet
    let onSave: (ActivityRecord) -> Void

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

                    Text("Log Activity")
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
                        // Pet indicator
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Pet")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(Color.appForeground)

                            HStack(spacing: 8) {
                                Text(petEmoji)
                                    .font(.system(size: 16))
                                Text(pet.name)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(.white)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appPrimary)
                            )
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 20)

                        // Form
                        VStack(spacing: 20) {
                            // Activity Type
                            FormField(label: "Activity type") {
                                LazyVGrid(columns: [
                                    GridItem(.flexible(), spacing: 12),
                                    GridItem(.flexible(), spacing: 12),
                                    GridItem(.flexible(), spacing: 12)
                                ], spacing: 12) {
                                    ForEach(ActivityType.allCases, id: \.self) { type in
                                        ActivityTypeChip(
                                            type: type,
                                            isSelected: viewModel.selectedType == type
                                        ) {
                                            viewModel.selectedType = type
                                        }
                                    }
                                }
                            }

                            // Time
                            FormField(label: "Time") {
                                HStack {
                                    DatePicker(
                                        "",
                                        selection: $viewModel.timestamp,
                                        displayedComponents: [.date, .hourAndMinute]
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

                            // Notes
                            FormField(label: "Notes (optional)") {
                                TextField("Add a note...", text: $viewModel.note, axis: .vertical)
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color.appForeground)
                                    .lineLimit(3...6)
                                    .padding(16)
                                    .frame(minHeight: 96, alignment: .topLeading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.appCard)
                                    )
                            }
                        }
                        .padding(.horizontal, 24)
                    }
                    .padding(.bottom, 100)
                }

                // Save Button
                VStack {
                    Button {
                        let activity = viewModel.createActivity(for: pet)
                        onSave(activity)
                        dismiss()
                    } label: {
                        Text("Save Activity")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appPrimary)
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
            .background(Color.appBackground)
            .navigationBarHidden(true)
        }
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
}

struct ActivityTypeChip: View {
    let type: ActivityType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: type.iconName)
                    .font(.system(size: 18))
                Text(type.displayName)
                    .font(.system(size: 11, weight: .medium))
            }
            .foregroundStyle(isSelected ? .white : Color.appForeground)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.appPrimary : Color.appCard)
            )
        }
        .buttonStyle(.plain)
    }
}
