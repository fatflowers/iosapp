import SwiftUI

struct ActivityListView: View {
    @Environment(ActivityService.self) private var activityService
    let pet: Pet
    @State private var viewModel = ActivityListViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.groupedActivities, id: \.date) { group in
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

                if viewModel.groupedActivities.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "list.bullet")
                            .font(.system(size: 40))
                            .foregroundStyle(Color.appMutedForeground)
                        Text("No activities recorded")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(Color.appMutedForeground)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 60)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 40)
        }
        .background(Color.appBackground)
        .navigationTitle("All Activities")
        .task {
            viewModel.inject(activityService: activityService)
            viewModel.loadActivities(for: pet)
        }
    }
}
