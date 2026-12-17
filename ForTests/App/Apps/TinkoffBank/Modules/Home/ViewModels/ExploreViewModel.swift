import Observation
import SwiftUI

/// Подборка путешествий или покупок для главного экрана.
@MainActor
@Observable
final class ExploreViewModel {
  // MARK: - Nested Types

  enum Kind {
    case travel
    case shopping
  }

  /// Крупный баннер подборки.
  struct Banner: Hashable {
    let title: String
    let subtitle: String
    let action: String
    let symbols: [String]
    let colors: [Color]
  }

  /// Категория покупок с иконкой.
  struct Category: Hashable, Identifiable {
    var id: String { title }
    let title: String
    let symbol: String
  }

  /// Маршрут или товар в карусели.
  struct Item: Hashable, Identifiable {
    var id: String { title }
    let title: String
    var category: String?
    var price: Int?
    var details: String?
    let symbol: String
    let colors: [Color]
  }

  // MARK: - Public Properties

  let kind: Kind
  /// Выбранная категория покупок или `nil` для всех.
  var selectedCategory: String?
  let categories = ExploreViewModel.shoppingCategories

  var banner: Banner {
    kind == .shopping ? Self.shoppingBanner : Self.travelBanner
  }

  var sectionTitle: String {
    kind == .shopping ? String(localized: "Популярные товары") : String(localized: "Популярные ж/д маршруты")
  }

  var items: [Item] {
    switch kind {
    case .travel:
      return Self.routes
    case .shopping:
      guard let selectedCategory else { return Self.products }
      return Self.products.filter { $0.category == selectedCategory }
    }
  }

  // MARK: - Private Properties

  private nonisolated static var travelBanner: Banner { Banner(
    title: String(localized: "Большая распродажа"),
    subtitle: String(localized: "Билеты на поезд от 595 ₽"),
    action: String(localized: "Посмотреть"),
    symbols: ["cup.and.saucer.fill", "book.closed.fill"],
    colors: [Color(red: 0.55, green: 0.47, blue: 0.38), Color(red: 0.23, green: 0.2, blue: 0.17)]
  ) }

  private nonisolated static var shoppingBanner: Banner { Banner(
    title: String(localized: "Праздничные подарки"),
    subtitle: String(localized: "Кэшбэк до 30% и скидки"),
    action: String(localized: "Хочу"),
    symbols: ["gift.fill", "sparkles"],
    colors: [Color(red: 0.72, green: 0.48, blue: 1), Color(red: 0.47, green: 0.27, blue: 0.92)]
  ) }

  private static let routes = [
    Item(
      title: "Туры на поезде",
      symbol: "train.side.front.car",
      colors: [Color(red: 0.62, green: 0.78, blue: 0.93), Color(red: 0.2, green: 0.3, blue: 0.4)]
    ),
    Item(
      title: "Поезд в Санкт-Петербург",
      price: 1198,
      details: "20 янв · из Москвы",
      symbol: "moon.stars.fill",
      colors: [Color(red: 0.95, green: 0.6, blue: 0.45), Color(red: 0.24, green: 0.2, blue: 0.45)]
    ),
    Item(
      title: "Поезд в Казань",
      price: 1800,
      details: "22 янв · из Москвы",
      symbol: "building.2.fill",
      colors: [Color(red: 0.45, green: 0.75, blue: 0.7), Color(red: 0.1, green: 0.3, blue: 0.35)]
    ),
  ]

  private static let shoppingCategories = [
    Category(title: "Электроника", symbol: "iphone"),
    Category(title: "Косметика", symbol: "sparkles"),
    Category(title: "Одежда", symbol: "tshirt.fill"),
    Category(title: "Дом и сад", symbol: "leaf.fill"),
    Category(title: "Техника", symbol: "washer.fill"),
  ]

  private static let products = [
    Item(
      title: "Умные часы",
      category: "Электроника",
      price: 24990,
      symbol: "applewatch",
      colors: [Color(white: 0.96), Color(white: 0.86)]
    ),
    Item(
      title: "Наушники",
      category: "Электроника",
      price: 12490,
      symbol: "headphones",
      colors: [Color(red: 0.9, green: 0.93, blue: 1), Color(red: 0.7, green: 0.78, blue: 0.95)]
    ),
    Item(
      title: "Крем для рук",
      category: "Косметика",
      price: 690,
      symbol: "drop.fill",
      colors: [Color(red: 0.98, green: 0.9, blue: 0.95), Color(red: 0.9, green: 0.7, blue: 0.85)]
    ),
    Item(
      title: "Свитер",
      category: "Одежда",
      price: 3990,
      symbol: "tshirt.fill",
      colors: [Color(red: 0.9, green: 0.9, blue: 1), Color(red: 0.7, green: 0.7, blue: 0.95)]
    ),
    Item(
      title: "Суккулент",
      category: "Дом и сад",
      price: 890,
      symbol: "leaf.fill",
      colors: [Color(red: 0.88, green: 0.97, blue: 0.9), Color(red: 0.6, green: 0.85, blue: 0.7)]
    ),
    Item(
      title: "Стиральная машина",
      category: "Техника",
      price: 32990,
      symbol: "washer.fill",
      colors: [Color(red: 0.9, green: 0.94, blue: 1), Color(red: 0.72, green: 0.8, blue: 0.95)]
    ),
  ]

  // MARK: - Initialization

  init(kind: Kind) {
    self.kind = kind
  }

  // MARK: - Public Methods

  /// Нажатие на категорию: выбирает её или снимает выбор.
  func toggleCategory(_ title: String) {
    selectedCategory = selectedCategory == title ? nil : title
  }
}
