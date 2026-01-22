import SwiftUI
import Observation

struct ActivityGroup {
    let date: Date
    var activities: [ActivityRecord]
}

@Observable
@MainActor
final class ActivityListViewModel {
    var groupedActivities: [ActivityGroup] = []
    var errorMessage: String?

    @ObservationIgnored
    private var activityService: ActivityService?
    @ObservationIgnored
    private var currentPet: Pet?

    func loadActivities(for pet: Pet) {
        currentPet = pet
        guard let service = activityService else { return }
        do {
            let activities = try service.fetchAll(for: pet)
            groupedActivities = groupByDate(activities)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func delete(from group: ActivityGroup, at indexSet: IndexSet) {
        guard let service = activityService else { return }
        for index in indexSet {
            let activity = group.activities[index]
            do {
                try service.delete(activity)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
        if let pet = currentPet {
            loadActivities(for: pet)
        }
    }

    func inject(activityService: ActivityService) {
        self.activityService = activityService
    }

    private func groupByDate(_ activities: [ActivityRecord]) -> [ActivityGroup] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: activities) { activity in
            calendar.startOfDay(for: activity.timestamp)
        }
        return grouped
            .map { ActivityGroup(date: $0.key, activities: $0.value) }
            .sorted { $0.date > $1.date }
    }
}
