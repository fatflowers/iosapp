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
    @State private var selectedTab: AppTab = .pets

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .pets:
                    PetListView()
                case .activities:
                    AllActivitiesView()
                case .settings:
                    SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}
