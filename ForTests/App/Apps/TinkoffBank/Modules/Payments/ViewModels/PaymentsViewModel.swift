import Observation
import SwiftUI

/// Состояние вкладки «Платежи»: избранное, быстрые ссылки, контакты, секции и поиск.
@MainActor
@Observable
final class PaymentsViewModel {
  // MARK: - Public Properties

  var query = ""
  private(set) var favorites: [BankService]
  let quickLinks: [BankService]
  let contacts: [BankContact]
  let sections: [BankServiceSection]

  /// Найденные сервисы без повторов; пустой список, если запрос пустой.
  var searchResults: [BankService] {
    let trimmedQuery = query.trimmingCharacters(in: .whitespaces)
    guard !trimmedQuery.isEmpty else { return [] }
    var seenIDs = Set<String>()
    return allServices.filter {
      $0.title.localizedCaseInsensitiveContains(trimmedQuery) && seenIDs.insert($0.id).inserted
    }
  }

  // MARK: - Private Properties

  /// Шаблоны, предложенные банком: голубой фон и крестик удаления.
  private var suggestedFavoriteIDs: Set<String>

  private var allServices: [BankService] {
    favorites + quickLinks + sections.flatMap(\.services)
  }

  // MARK: - Initialization

  init(
    favorites: [BankService] = PaymentsViewModel.sampleFavorites,
    suggestedFavoriteIDs: Set<String> = PaymentsViewModel.sampleSuggestedIDs,
    contacts: [BankContact] = BankContact.frequent,
    sections: [BankServiceSection] = PaymentsViewModel.sampleSections
  ) {
    self.favorites = favorites
    self.suggestedFavoriteIDs = suggestedFavoriteIDs
    self.contacts = contacts
    self.sections = sections
    quickLinks = Self.sampleQuickLinks
  }

  // MARK: - Public Methods

  func isSuggested(_ service: BankService) -> Bool {
    suggestedFavoriteIDs.contains(service.id)
  }

  func removeFavorite(_ service: BankService) {
    favorites.removeAll { $0.id == service.id }
    suggestedFavoriteIDs.remove(service.id)
  }
}

// MARK: - Samples

extension PaymentsViewModel {
  static let sampleSuggestedIDs: Set<String> = ["Копилка → Получка", "Получка → Дебетовая"]

  nonisolated static var sampleFavorites: [BankService] { [
    BankService(title: "Копилка → Получка", icon: "arrow.left.arrow.right", sheet: .deposit),
    BankService(title: "Получка → Дебетовая", icon: "arrow.left.arrow.right", sheet: .deposit),
    BankService(
      title: "Зарубежный банк",
      icon: "globe",
      subtitle: String(localized: "Шаблон перевода"),
      tint: BankStyle.Colors.positive
    ),
    BankService(
      title: "Анна М.",
      icon: "checkmark.circle.fill",
      subtitle: String(localized: "Перевод по телефону"),
      tint: BankStyle.Colors.positive
    ),
  ] }

  nonisolated static var sampleQuickLinks: [BankService] { [
    BankService(title: String(localized: "На оплату"), icon: "doc.text.fill", subtitle: String(localized: "Счета, штрафы и налоги")),
    BankService(
      title: String(localized: "Регулярные"),
      icon: "arrow.triangle.2.circlepath",
      subtitle: String(localized: "Автоплатежи и подписки")
    ),
  ] }

  nonisolated static var sampleSections: [BankServiceSection] { [
    BankServiceSection(
      title: String(localized: "Переводы"),
      services: [
        BankService(title: String(localized: "Между счетами"), icon: "arrow.left.arrow.right", sheet: .deposit),
        BankService(title: String(localized: "По номеру карты"), icon: "creditcard.fill"),
        BankService(title: String(localized: "В другую страну"), icon: "globe.europe.africa.fill"),
        BankService(title: String(localized: "По реквизитам"), icon: "rublesign.circle.fill"),
        BankService(title: String(localized: "По телефону"), icon: "phone.fill", sheet: .transfer(recipient: nil)),
      ]
    ),
    BankServiceSection(
      title: String(localized: "Платежи"),
      services: [
        BankService(title: String(localized: "Мобильная связь"), icon: "iphone"),
        BankService(title: String(localized: "ЖКХ"), icon: "house.fill"),
        BankService(title: String(localized: "Игры"), icon: "gamecontroller.fill"),
        BankService(title: String(localized: "Онлайн-сервисы"), icon: "play.rectangle.fill"),
        BankService(title: String(localized: "Интернет и ТВ"), icon: "wifi"),
        BankService(title: String(localized: "Штрафы"), icon: "car.fill"),
        BankService(title: String(localized: "Налоги"), icon: "building.columns.fill"),
      ]
    ),
    BankServiceSection(
      title: String(localized: "Действия"),
      services: [
        BankService(title: String(localized: "Запросить деньги"), icon: "arrow.down.circle.fill"),
        BankService(title: String(localized: "Снять наличные"), icon: "banknote.fill"),
      ],
      showsAllButton: false
    ),
  ] }
}
