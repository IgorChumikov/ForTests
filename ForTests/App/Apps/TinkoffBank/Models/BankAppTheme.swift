import SwiftUI

/// Оформление приложения, выбирается в настройках.
enum BankAppTheme: String, CaseIterable, Identifiable {
  case system, light, dark

  var id: Self { self }

  var title: String {
    switch self {
    case .system: String(localized: "Как в системе")
    case .light: String(localized: "Светлая")
    case .dark: String(localized: "Тёмная")
    }
  }

  /// `nil` оставляет системное оформление.
  var colorScheme: ColorScheme? {
    switch self {
    case .system: nil
    case .light: .light
    case .dark: .dark
    }
  }
}
