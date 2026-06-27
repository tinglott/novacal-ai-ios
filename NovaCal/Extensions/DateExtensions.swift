import Foundation

extension Date {
    func startOfMonth() -> Date {
        Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: self))!
    }

    func endOfMonth() -> Date {
        Calendar.current.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth())!
    }
}

extension Calendar {
    func generateDates(for interval: DateInterval) -> [Date] {
        var dates: [Date] = []
        var date = interval.start
        while date <= interval.end {
            dates.append(date)
            date = self.date(byAdding: .day, value: 1, to: date)!
        }
        return dates
    }
}
