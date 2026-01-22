import SwiftData
import Foundation

@MainActor
final class AppContainer {
    let modelContainer: ModelContainer
    let petService: PetService
    let activityService: ActivityService

    init() {
        do {
            let schema = Schema([Pet.self, ActivityRecord.self])
            let config = ModelConfiguration(isStoredInMemoryOnly: false)
            modelContainer = try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }

        let context = modelContainer.mainContext
        petService = PetService(modelContext: context)
        activityService = ActivityService(modelContext: context)
    }
}
