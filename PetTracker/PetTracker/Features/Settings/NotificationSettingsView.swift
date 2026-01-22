import SwiftUI

struct NotificationSettingsView: View {
    @State private var feedingReminder = true
    @State private var feedingTime = defaultMorningTime()
    @State private var walkingReminder = false
    @State private var walkingTime = defaultEveningTime()

    var body: some View {
        List {
            Section("Feeding Reminder") {
                Toggle("Enable", isOn: $feedingReminder)
                if feedingReminder {
                    DatePicker("Time", selection: $feedingTime, displayedComponents: .hourAndMinute)
                }
            }

            Section("Walking Reminder") {
                Toggle("Enable", isOn: $walkingReminder)
                if walkingReminder {
                    DatePicker("Time", selection: $walkingTime, displayedComponents: .hourAndMinute)
                }
            }
        }
        .navigationTitle("Reminders")
        .navigationBarTitleDisplayMode(.inline)
    }

    private static func defaultMorningTime() -> Date {
        Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? Date()
    }

    private static func defaultEveningTime() -> Date {
        Calendar.current.date(from: DateComponents(hour: 18, minute: 0)) ?? Date()
    }
}
