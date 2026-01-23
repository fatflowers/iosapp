import SwiftUI

enum AppTab: Int, CaseIterable {
    case pets
    case activities
    case settings

    var title: String {
        switch self {
        case .pets: return "Pets"
        case .activities: return "Activity"
        case .settings: return "Settings"
        }
    }

    var iconName: String {
        switch self {
        case .pets: return "pawprint.fill"
        case .activities: return "list.bullet"
        case .settings: return "gearshape"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: AppTab

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                ForEach(AppTab.allCases, id: \.rawValue) { tab in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: tab.iconName)
                                .font(.system(size: 18))
                            Text(tab.title)
                                .font(.system(size: 10, weight: .medium))
                        }
                        .foregroundStyle(selectedTab == tab ? .white : .appMutedForeground)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(
                            RoundedRectangle(cornerRadius: 26)
                                .fill(selectedTab == tab ? Color.appPrimary : Color.clear)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(4)
            .background(
                RoundedRectangle(cornerRadius: 32)
                    .fill(Color.appCard)
            )
            .padding(.horizontal, 24)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
        .background(Color.appBackground)
    }
}
