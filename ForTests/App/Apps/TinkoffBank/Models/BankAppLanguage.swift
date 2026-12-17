import Foundation

/// Язык приложения, выбирается в настройках и переключается без перезапуска.
enum BankAppLanguage: String, CaseIterable, Identifiable {
  case russian = "ru"
  case english = "en"

  // MARK: - Constants

  private static let storageKey = "bank.language"

  // MARK: - Public Properties

  var id: Self { self }

  /// Название языка на нём самом, как в системных настройках.
  var title: String {
    switch self {
    case .russian: "Русский"
    case .english: "English"
    }
  }

  /// Локаль для поиска переводов и форматирования дат.
  var locale: Locale {
    switch self {
    case .russian: Locale(identifier: "ru_RU")
    case .english: Locale(identifier: "en_US")
    }
  }

  /// На английском под суммами в рублях показываются суммы в долларах.
  var showsDollarAmounts: Bool { self == .english }

  /// Выбранный язык. Хранится в `UserDefaults`, поэтому его можно читать из любого потока.
  static var current: BankAppLanguage {
    get {
      UserDefaults.standard.string(forKey: storageKey).flatMap(Self.init(rawValue:)) ?? .russian
    }
    set {
      UserDefaults.standard.set(newValue.rawValue, forKey: storageKey)
    }
  }
}
