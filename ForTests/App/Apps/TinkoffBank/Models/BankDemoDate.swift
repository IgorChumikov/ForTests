import Foundation

/// Демонстрационные «сегодня» и текущее время.
///
/// Демо-данные привязаны к 15 января 2027 года, чтобы презентация в 2027 году показывала
/// свежие операции. Время идёт от момента запуска, поэтому новые сообщения и операции
/// получают реальные минуты.
enum BankDemoDate {
  // MARK: - Public Properties

  /// 15 января 2027, 14:30 по Москве.
  static let start: Date = {
    var components = DateComponents(year: 2027, month: 1, day: 15, hour: 14, minute: 30)
    components.timeZone = TimeZone(identifier: "Europe/Moscow")
    return Calendar(identifier: .gregorian).date(from: components) ?? .now
  }()

  // MARK: - Private Properties

  private static let launch = Date.now

  // MARK: - Public Methods

  /// Демонстрационное текущее время: `start` плюс время с момента запуска.
  static func now() -> Date {
    start.addingTimeInterval(Date.now.timeIntervalSince(launch))
  }
}
