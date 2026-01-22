import SwiftUI

struct SettingsView: View {
    @State private var viewModel = SettingsViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section("Notifications") {
                    Toggle("Enable Reminders", isOn: $viewModel.notificationsEnabled)
                        .onChange(of: viewModel.notificationsEnabled) { _, newValue in
                            viewModel.toggleNotifications(enabled: newValue)
                        }

                    if viewModel.notificationsEnabled {
                        NavigationLink {
                            NotificationSettingsView()
                        } label: {
                            Text("Reminder Settings")
                        }
                    }
                }

                Section("About") {
                    LabeledContent("Version", value: viewModel.appVersion)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
