import SwiftUI

struct SettingsView: View {
    @State private var viewModel = SettingsViewModel()

    private var notificationsBinding: Binding<Bool> {
        Binding(
            get: { viewModel.notificationsEnabled },
            set: { newValue in
                viewModel.notificationsEnabled = newValue
                viewModel.toggleNotifications(enabled: newValue)
            }
        )
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Settings")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundStyle(Color.appForeground)
                        .tracking(-0.5)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 16)

                ScrollView {
                    VStack(spacing: 24) {
                        // Notifications Section
                        SettingsSection(title: "Notifications") {
                            VStack(spacing: 0) {
                                SettingsToggleRow(
                                    title: "Feeding reminders",
                                    subtitle: "Get notified when it's feeding time",
                                    isOn: notificationsBinding
                                )
                                SettingsDivider()
                                SettingsToggleRow(
                                    title: "Walk reminders",
                                    subtitle: "Daily walk schedule notifications",
                                    isOn: notificationsBinding
                                )
                                SettingsDivider()
                                SettingsToggleRow(
                                    title: "Health checkups",
                                    subtitle: "Vaccination and vet visit reminders",
                                    isOn: notificationsBinding
                                )
                            }
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        // General Section
                        SettingsSection(title: "General") {
                            VStack(spacing: 0) {
                                SettingsNavigationRow(
                                    icon: "globe",
                                    title: "Language",
                                    value: "English"
                                )
                                SettingsDivider(leadingPadding: 48)
                                SettingsNavigationRow(
                                    icon: "paintpalette",
                                    title: "Appearance",
                                    value: "System"
                                )
                            }
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        // About Section
                        SettingsSection(title: "About") {
                            HStack {
                                Text("Version")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.appForeground)
                                Spacer()
                                Text(viewModel.appVersion)
                                    .font(.system(size: 13))
                                    .foregroundStyle(Color.appMutedForeground)
                            }
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 120)
                }
            }
            .background(Color.appBackground)
            .navigationBarHidden(true)
        }
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.appForeground)
            content
        }
    }
}

struct SettingsToggleRow: View {
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appForeground)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(Color.appMutedForeground)
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(Color.appPrimary)
        }
        .padding(16)
    }
}

struct SettingsNavigationRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundStyle(Color.appMutedForeground)
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appForeground)
            }
            Spacer()
            HStack(spacing: 8) {
                Text(value)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.appMutedForeground)
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.appMutedForeground)
            }
        }
        .padding(16)
    }
}

struct SettingsDivider: View {
    var leadingPadding: CGFloat = 16

    var body: some View {
        Rectangle()
            .fill(Color.appSecondary)
            .frame(height: 1)
            .padding(.leading, leadingPadding)
            .padding(.trailing, 16)
    }
}
