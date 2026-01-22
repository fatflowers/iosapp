import SwiftUI
import SwiftData

@main
struct PetTrackerApp: App {
    let container: AppContainer

    init() {
        container = AppContainer()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(container.petService)
                .environment(container.activityService)
        }
        .modelContainer(container.modelContainer)
    }
}

struct ContentView: View {
    var body: some View {
        PetListView()
    }
}
