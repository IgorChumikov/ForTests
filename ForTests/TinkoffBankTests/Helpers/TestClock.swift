import Foundation

/// Фиксированные календарь и дата: тесты не зависят от текущего времени и часового пояса.
enum TestClock {
  static let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Moscow") ?? .gmt
    return calendar
  }()

  /// 16 декабря 2026, 12:00 по Москве.
  static let now: Date = {
    let components = DateComponents(year: 2026, month: 12, day: 16, hour: 12)
    return calendar.date(from: components) ?? Date(timeIntervalSince1970: .zero)
  }()

  static func date(daysAgo days: Int) -> Date {
    calendar.date(byAdding: .day, value: -days, to: now) ?? now
  }
}
