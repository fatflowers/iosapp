import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddActivityViewModel()

    let pet: Pet
    let onSave: (ActivityRecord) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Activity Type") {
                    Picker("Type", selection: $viewModel.selectedType) {
                        ForEach(ActivityType.allCases, id: \.self) { type in
                            Label(type.displayName, systemImage: type.iconName)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.inline)
                    .labelsHidden()
                }

                Section("When") {
                    DatePicker(
                        "Time",
                        selection: $viewModel.timestamp,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                }

                Section("Notes (optional)") {
                    TextField("Add a note...", text: $viewModel.note, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Activity")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let activity = viewModel.createActivity(for: pet)
                        onSave(activity)
                        dismiss()
                    }
                }
            }
        }
    }
}
