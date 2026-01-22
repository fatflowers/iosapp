import SwiftUI
import Observation

@Observable
@MainActor
final class PetDetailViewModel {
    var recentActivities: [ActivityRecord] = []
    var errorMessage: String?

    @ObservationIgnored
    private var activityService: ActivityService?

    func loadActivities(for pet: Pet) {
        guard let service = activityService else { return }
        do {
            recentActivities = try service.fetchRecent(for: pet, limit: 10)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func add(_ activity: ActivityRecord) {
        guard let service = activityService, let pet = activity.pet else { return }
        do {
            try service.add(activity)
            loadActivities(for: pet)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func inject(activityService: ActivityService) {
        self.activityService = activityService
    }
}
