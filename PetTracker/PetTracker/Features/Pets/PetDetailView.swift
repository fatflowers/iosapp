import SwiftUI

struct PetDetailView: View {
    @Environment(ActivityService.self) private var activityService
    let pet: Pet
    @State private var viewModel = PetDetailViewModel()
    @State private var showingAddActivity = false

    var body: some View {
        List {
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 12) {
                        PetAvatarView(imageData: pet.avatarData, size: 100)
                        Text(pet.name)
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text(pet.species)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }

            Section("Recent Activities") {
                if viewModel.recentActivities.isEmpty {
                    Text("No activities yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(viewModel.recentActivities) { activity in
                        ActivityCard(activity: activity)
                    }
                }
            }
        }
        .navigationTitle(pet.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingAddActivity = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddActivity) {
            AddActivityView(pet: pet) { activity in
                viewModel.add(activity)
            }
        }
        .task {
            viewModel.inject(activityService: activityService)
            viewModel.loadActivities(for: pet)
        }
    }
}
