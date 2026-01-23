import SwiftUI

struct PetDetailView: View {
    @Environment(ActivityService.self) private var activityService
    @Environment(\.dismiss) private var dismiss
    let pet: Pet
    @State private var viewModel = PetDetailViewModel()
    @State private var showingAddActivity = false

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

    private var avatarColor: Color {
        let colors: [Color] = [.petAvatarOrange, .petAvatarPurple, .petAvatarGreen]
        let index = abs(pet.name.hashValue) % colors.count
        return colors[index]
    }

    private var petDescription: String {
        var parts: [String] = [pet.species]
        if let gender = pet.gender {
            parts.append(gender.displayName)
        }
        if let birthDate = pet.birthDate {
            let years = Calendar.current.dateComponents([.year], from: birthDate, to: Date()).year ?? 0
            if years > 0 {
                parts.append("\(years) years")
            }
        }
        return parts.joined(separator: " · ")
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 16))
                        Text("Back")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundStyle(Color.appForeground)
                }

                Spacer()

                Button {
                    // Edit placeholder
                } label: {
                    Image(systemName: "pencil")
                        .font(.system(size: 14))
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

            ScrollView {
                VStack(spacing: 0) {
                    // Profile Section
                    VStack(spacing: 16) {
                        if let data = pet.avatarData, let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 88, height: 88)
                                .clipShape(RoundedRectangle(cornerRadius: 44))
                        } else {
                            Text(petEmoji)
                                .font(.system(size: 44))
                                .frame(width: 88, height: 88)
                                .background(
                                    RoundedRectangle(cornerRadius: 44)
                                        .fill(avatarColor)
                                )
                        }

                        VStack(spacing: 4) {
                            Text(pet.name)
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundStyle(Color.appForeground)
                                .tracking(-0.5)
                            Text(petDescription)
                                .font(.system(size: 13))
                                .foregroundStyle(Color.appMutedForeground)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)

                    // Quick Actions
                    HStack(spacing: 12) {
                        QuickActionButton(icon: "fork.knife", label: "Feed") {
                            logQuickActivity(.feeding)
                        }
                        QuickActionButton(icon: "figure.walk", label: "Walk") {
                            logQuickActivity(.walking)
                        }
                        QuickActionButton(icon: "tennisball", label: "Play") {
                            logQuickActivity(.play)
                        }
                        QuickActionButton(icon: "cross.case", label: "Health") {
                            logQuickActivity(.veterinary)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                    // Today's Activities
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("Today's activities")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(Color.appForeground)
                            Spacer()
                            NavigationLink {
                                ActivityListView(pet: pet)
                            } label: {
                                Text("View all")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundStyle(Color.appPrimary)
                            }
                        }

                        if viewModel.recentActivities.isEmpty {
                            VStack(spacing: 8) {
                                Image(systemName: "list.bullet")
                                    .font(.system(size: 24))
                                    .foregroundStyle(Color.appMutedForeground)
                                Text("No activities today")
                                    .font(.system(size: 13))
                                    .foregroundStyle(Color.appMutedForeground)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 24)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                        } else {
                            VStack(spacing: 0) {
                                ForEach(Array(viewModel.recentActivities.enumerated()), id: \.element.id) { index, activity in
                                    ActivityRowView(activity: activity)
                                    if index < viewModel.recentActivities.count - 1 {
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
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.appBackground)
        .navigationBarHidden(true)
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

    private func logQuickActivity(_ type: ActivityType) {
        let activity = ActivityRecord(type: type, pet: pet)
        viewModel.add(activity)
    }
}

struct QuickActionButton: View {
    let icon: String
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(Color.appPrimary)
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Color.appForeground)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .padding(.horizontal, 12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.appCard)
            )
        }
        .buttonStyle(.plain)
    }
}
