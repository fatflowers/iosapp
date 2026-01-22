import Foundation

enum DateHelper {
    static func startOfDay(_ date: Date) -> Date {
        Calendar.current.startOfDay(for: date)
    }

    static func endOfDay(_ date: Date) -> Date {
        let start = startOfDay(date)
        return Calendar.current.date(byAdding: .day, value: 1, to: start)?.addingTimeInterval(-1) ?? date
    }

    static func dateComponents(from date: Date, components: Set<Calendar.Component> = [.hour, .minute]) -> DateComponents {
        Calendar.current.dateComponents(components, from: date)
    }
}
