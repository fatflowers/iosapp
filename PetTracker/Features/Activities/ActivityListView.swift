import SwiftUI

struct ActivityListView: View {
    let pet: Pet
    @State private var viewModel = ActivityListViewModel()

    var body: some View {
        List {
            ForEach(viewModel.groupedActivities, id: \.date) { group in
                Section(header: Text(group.date, style: .date)) {
                    ForEach(group.activities) { activity in
                        ActivityCard(activity: activity)
                    }
                    .onDelete { indexSet in
                        viewModel.delete(from: group, at: indexSet)
                    }
                }
            }
        }
        .navigationTitle("All Activities")
        .task {
            viewModel.loadActivities(for: pet)
        }
    }
}
