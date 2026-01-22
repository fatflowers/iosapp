import SwiftUI

struct ActivityCard: View {
    let activity: ActivityRecord

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: activity.type.iconName)
                .font(.title2)
                .foregroundStyle(.tint)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 4) {
                Text(activity.type.displayName)
                    .font(.headline)

                if let note = activity.note {
                    Text(note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }

            Spacer()

            Text(activity.timestamp, style: .time)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
