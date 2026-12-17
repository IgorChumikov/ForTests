import Observation
import SwiftUI

/// Состояние вкладки «Город»: город, монеты, категории кэшбэка, подборки и поиск.
@MainActor
@Observable
final class CityViewModel {
  // MARK: - Public Properties

  var city = "Москва"
  var query = ""
  private(set) var coins = 0
  let cities = ["Москва", "Санкт-Петербург", "Казань", "Екатеринбург", "Новосибирск"]
  let featuredCategory = CityViewModel.sampleFeaturedCategory
  let categories = CityViewModel.sampleCategories
  let quickLinks = CityViewModel.sampleQuickLinks
  let shoppingProducts = CityViewModel.sampleShoppingProducts
  let stores = CityViewModel.sampleStores
  let groceries = CityViewModel.sampleGroceries
  let prize = BankService(
    title: String(localized: "Призы каждые 2 недели"),
    icon: "gift.fill",
    subtitle: String(localized: "Покупайте в Городе, получайте билеты и участвуйте в розыгрышах"),
    tint: BankStyle.Colors.positive
  )
  let promoCodes = BankService(
    title: String(localized: "Ваши промокоды"),
    icon: "ticket.fill",
    subtitle: String(localized: "Скидки партнёров на ваш выбор")
  )
  let orders = BankService(title: String(localized: "Заказы"), icon: "bag.fill", subtitle: String(localized: "Покупки и бронирования"))
  let delivery = BankService(
    title: String(localized: "Ужин, завтрак и ещё немного"),
    icon: "fork.knife",
    subtitle: String(localized: "Закажите в Гастрономе с доставкой на дом"),
    tint: BankStyle.Colors.positive
  )
  let lottery = BankService(
    title: String(localized: "10 000 000 ₽ на счёт и другие призы в Призограде"),
    icon: "banknote.fill",
    tint: BankStyle.Colors.positive
  )

  /// Сервисы, чьё название содержит запрос.
  var searchResults: [BankService] {
    let services = [featuredCategory.service] + categories.map(\.service) + quickLinks
    return services.filter { $0.title.localizedCaseInsensitiveContains(query) }
  }

  // MARK: - Public Methods

  /// Сервис магазина для перехода из знака доставки.
  func service(for store: BankStore) -> BankService {
    BankService(title: store.name, icon: "cart.fill", tint: store.color)
  }
}

// MARK: - Samples

extension CityViewModel {
  nonisolated static var sampleFeaturedCategory: BankCategory { BankCategory(
    service: BankService(title: String(localized: "Супермаркеты"), icon: "basket.fill", tint: .orange),
    cashback: 34,
    fill: BankStyle.Colors.positive.opacity(0.1)
  ) }

  nonisolated static var sampleCategories: [BankCategory] { [
    BankCategory(
      service: BankService(title: String(localized: "Топливо"), icon: "fuelpump.fill"),
      cashback: 17,
      fill: BankStyle.Colors.accent.opacity(0.1)
    ),
    BankCategory(
      service: BankService(title: String(localized: "Шопинг"), icon: "bag.fill", tint: BankStyle.Colors.decorPurple),
      cashback: 42,
      fill: BankStyle.Colors.decorPurple.opacity(0.16)
    ),
  ] }

  nonisolated static var sampleQuickLinks: [BankService] { [
    BankService(title: String(localized: "Путешествия"), icon: "airplane", tint: BankStyle.Colors.decorOrange),
    BankService(title: String(localized: "Афиша"), icon: "theatermasks.fill", tint: .pink),
    BankService(title: String(localized: "Отели"), icon: "bed.double.fill", tint: BankStyle.Colors.decorOrange),
    BankService(title: String(localized: "Призоград"), icon: "gift.fill", tint: BankStyle.Colors.decorPurple),
    BankService(title: String(localized: "Купить авто"), icon: "car.fill", tint: .gray),
    BankService(title: String(localized: "Рестораны"), icon: "fork.knife", tint: .red),
  ] }

  static let sampleShoppingProducts = [
    BankProduct(
      name: "Ёлка искусственная 180 см, литая",
      seller: "Зимний двор",
      price: 6982,
      oldPrice: 23000,
      points: 69,
      symbol: "tree.fill",
      tint: .green
    ),
    BankProduct(
      name: "Телевизор 55\" 4K",
      seller: "Техно Маркет",
      price: 47485,
      points: 4748,
      symbol: "tv.fill",
      tint: .indigo
    ),
    BankProduct(
      name: "Гирлянда «Звёздный дождь»",
      seller: "Зимний двор",
      price: 1290,
      oldPrice: 1990,
      points: 12,
      symbol: "sparkles",
      tint: BankStyle.Colors.decorOrange
    ),
    BankProduct(
      name: "Наушники беспроводные",
      seller: "Техно Маркет",
      price: 8990,
      points: 449,
      symbol: "headphones",
      tint: .teal
    ),
  ]

  static let sampleStores = [
    BankStore(name: "Гастроном", color: .red, cashback: 20, delivery: "20–50 мин"),
    BankStore(
      name: "Маркет",
      color: Color(red: 0.85, green: 0.1, blue: 0.15),
      cashback: 20,
      delivery: "70–150 мин"
    ),
    BankStore(
      name: "Пятый угол",
      color: BankStyle.Colors.positive,
      cashback: 34,
      delivery: "20–35 мин"
    ),
    BankStore(name: "Дом еды", color: .orange, cashback: 20, delivery: "17:08–17:38"),
  ]

  static let sampleGroceries = [
    BankProduct(
      name: "Мандарины",
      seller: "Гастроном",
      price: 201,
      symbol: "circle.hexagongrid.fill",
      tint: .orange
    ),
    BankProduct(
      name: "Яйцо куриное С0, 10 шт",
      seller: "Гастроном",
      price: 120,
      oldPrice: 139,
      symbol: "oval.portrait.fill",
      tint: .brown
    ),
    BankProduct(name: "Лук репчатый", seller: "Гастроном", price: 44, symbol: "leaf.fill", tint: .green),
    BankProduct(
      name: "Молоко 3,2%",
      seller: "Маркет",
      price: 99,
      oldPrice: 115,
      symbol: "waterbottle.fill",
      tint: .blue
    ),
  ]
}
