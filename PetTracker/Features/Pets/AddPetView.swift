import SwiftUI

struct AddPetView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddPetViewModel()

    let onSave: (Pet) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $viewModel.name)
                    TextField("Species (e.g., Dog, Cat)", text: $viewModel.species)
                    TextField("Breed (optional)", text: $viewModel.breed)
                }

                Section {
                    DatePicker(
                        "Birth Date",
                        selection: $viewModel.birthDate,
                        displayedComponents: .date
                    )
                    Toggle("I know the birth date", isOn: $viewModel.hasBirthDate)
                }
            }
            .navigationTitle("Add Pet")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if let pet = viewModel.createPet() {
                            onSave(pet)
                            dismiss()
                        }
                    }
                    .disabled(!viewModel.isValid)
                }
            }
        }
    }
}
