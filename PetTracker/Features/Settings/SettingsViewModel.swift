import SwiftUI
import Observation

@Observable
@MainActor
final class SettingsViewModel {
    var notificationsEnabled: Bool = false

    var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    init() {
        loadSettings()
    }

    func toggleNotifications(enabled: Bool) {
        if enabled {
            Task {
                let granted = await NotificationService.shared.requestAuthorization()
                if !granted {
                    notificationsEnabled = false
                } else {
                    saveSettings()
                }
            }
        } else {
            NotificationService.shared.cancelAllReminders()
            saveSettings()
        }
    }

    private func loadSettings() {
        notificationsEnabled = UserDefaults.standard.bool(forKey: "notificationsEnabled")
    }

    private func saveSettings() {
        UserDefaults.standard.set(notificationsEnabled, forKey: "notificationsEnabled")
    }
}
