import Observation
import SwiftUI

/// Подборка путешествий или покупок для главного экрана.
@MainActor
@Observable
final class ExploreViewModel {
  enum Kind {
    case travel
    case shopping
  }

  // MARK: - Public Properties

  let kind: Kind
  /// Выбранная категория покупок или `nil` для всех.
  var selectedCategory: String?
  let categories = ["Техника", "Красота", "Дом", "Одежда"]

  var bannerTitle: String {
    kind == .shopping ? String(localized: "Зимние скидки") : String(localized: "До 10% за путешествия")
  }
  var bannerIcon: String { kind == .shopping ? "bag.fill" : "airplane" }
  var bannerColor: Color { kind == .shopping ? .purple : .cyan }
  var sectionTitle: String {
    kind == .shopping ? String(localized: "Популярные товары") : String(localized: "Популярные маршруты")
  }
  var itemIcon: String { kind == .shopping ? "bag" : "tram.fill" }
  var itemColor: Color { kind == .shopping ? .pink : .blue }

  var items: [String] {
    switch kind {
    case .travel:
      return Self.routes
    case .shopping:
      guard let selectedCategory else { return Self.products }
      return Self.products.filter { $0.hasPrefix(selectedCategory) }
    }
  }

  // MARK: - Private Properties

  private static let routes = ["Поезд в Петербург · 776 ₽", "Туры на поезде", "Казань · 1 800 ₽"]
  private static let products = [
    "Техника · Консоль", "Красота · Крем", "Дом · Лампа", "Одежда · Свитер",
  ]

  // MARK: - Initialization

  init(kind: Kind) {
    self.kind = kind
  }
}
