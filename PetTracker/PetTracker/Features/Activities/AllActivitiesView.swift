import SwiftUI

struct AllActivitiesView: View {
    @Environment(ActivityService.self) private var activityService
    @Environment(PetService.self) private var petService
    @State private var activities: [ActivityRecord] = []
    @State private var selectedFilter: ActivityFilter = .all
    @State private var showingAddActivity = false
    @State private var showingNoPetsAlert = false
    @State private var showingPetPicker = false
    @State private var selectedPet: Pet?
    @State private var pets: [Pet] = []

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Activities")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundStyle(Color.appForeground)
                    Spacer()
                    Button {
                        switch AddActivityFlow.target(for: pets) {
                        case .none:
                            showingNoPetsAlert = true
                        case .single(let pet):
                            selectedPet = pet
                            showingAddActivity = true
                        case .multiple:
                            selectedPet = nil
                            showingPetPicker = true
                        }
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.appPrimary)
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 16)

                // Segmented Control
                HStack(spacing: 0) {
                    ForEach(ActivityFilter.allCases, id: \.self) { filter in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedFilter = filter
                            }
                        } label: {
                            Text(filter.title)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(selectedFilter == filter ? .white : .appMutedForeground)
                                .frame(maxWidth: .infinity)
                                .frame(height: 36)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(selectedFilter == filter ? Color.appPrimary : Color.clear)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(4)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.appCard)
                )
                .padding(.horizontal, 24)

                // Content
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(groupedActivities, id: \.date) { group in
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text(group.date.relativeDescription)
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundStyle(Color.appForeground)
                                    Spacer()
                                    Text("\(group.activities.count) activities")
                                        .font(.system(size: 13))
                                        .foregroundStyle(Color.appMutedForeground)
                                }

                                VStack(spacing: 0) {
                                    ForEach(Array(group.activities.enumerated()), id: \.element.id) { index, activity in
                                        ActivityRowView(activity: activity)
                                        if index < group.activities.count - 1 {
                                            Divider()
                                                .padding(.leading, 68)
                                        }
                                    }
                                }
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.appCard)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                        }

                        if filteredActivities.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "list.bullet")
                                    .font(.system(size: 40))
                                    .foregroundStyle(Color.appMutedForeground)
                                Text("No activities yet")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundStyle(Color.appMutedForeground)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 60)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 120)
                }
            }
            .background(Color.appBackground)
            .navigationBarHidden(true)
            .alert("Add a pet first", isPresented: $showingNoPetsAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("You need at least one pet before you can add an activity.")
            }
            .confirmationDialog("Choose a pet", isPresented: $showingPetPicker, titleVisibility: .visible) {
                ForEach(pets, id: \.id) { pet in
                    Button(pet.name) {
                        selectedPet = pet
                        showingAddActivity = true
                    }
                }
            }
            .sheet(isPresented: $showingAddActivity, onDismiss: { selectedPet = nil }) {
                if let selectedPet {
                    AddActivityView(pet: selectedPet) { activity in
                        do {
                            try activityService.add(activity)
                            loadActivities()
                        } catch {}
                    }
                }
            }
            .task {
                loadActivities()
                loadPets()
            }
        }
    }

    private var filteredActivities: [ActivityRecord] {
        switch selectedFilter {
        case .all:
            return activities
        case .feeding:
            return activities.filter { $0.type == .feeding }
        case .walking:
            return activities.filter { $0.type == .walking }
        }
    }

    private var groupedActivities: [ActivityGroup] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: filteredActivities) { activity in
            calendar.startOfDay(for: activity.timestamp)
        }
        return grouped
            .map { ActivityGroup(date: $0.key, activities: $0.value) }
            .sorted { $0.date > $1.date }
    }

    private func loadActivities() {
        do {
            activities = try activityService.fetchAll()
        } catch {}
    }

    private func loadPets() {
        do {
            pets = try petService.fetchAll()
        } catch {}
    }
}

enum ActivityFilter: CaseIterable {
    case all, feeding, walking

    var title: String {
        switch self {
        case .all: return "All"
        case .feeding: return "Feed"
        case .walking: return "Walk"
        }
    }
}

struct ActivityRowView: View {
    let activity: ActivityRecord

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: activity.type.iconName)
                .font(.system(size: 16))
                .foregroundStyle(Color.appPrimary)
                .frame(width: 40, height: 40)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.appPrimary.opacity(0.12))
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(activity.type.displayName)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appForeground)
                if let note = activity.note, !note.isEmpty {
                    Text(note)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.appMutedForeground)
                        .lineLimit(1)
                }
            }

            Spacer()

            Text(activity.timestamp, style: .time)
                .font(.system(size: 12))
                .foregroundStyle(Color.appMutedForeground)
        }
        .padding(16)
    }
}
