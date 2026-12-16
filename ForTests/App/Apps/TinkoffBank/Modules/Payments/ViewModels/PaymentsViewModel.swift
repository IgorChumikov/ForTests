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
    contacts: [BankContact] = BankContact.samples,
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

  static let sampleFavorites = [
    BankService(title: "Копилка → Получка", icon: "arrow.left.arrow.right", sheet: .deposit),
    BankService(title: "Получка → Дебетовая", icon: "arrow.left.arrow.right", sheet: .deposit),
    BankService(
      title: "Зарубежный банк",
      icon: "globe",
      subtitle: "Шаблон перевода",
      tint: BankStyle.Colors.positive
    ),
    BankService(
      title: "Анна М.",
      icon: "checkmark.circle.fill",
      subtitle: "Перевод по телефону",
      tint: BankStyle.Colors.positive
    ),
  ]

  static let sampleQuickLinks = [
    BankService(title: "На оплату", icon: "doc.text.fill", subtitle: "Счета, штрафы и налоги"),
    BankService(
      title: "Регулярные",
      icon: "arrow.triangle.2.circlepath",
      subtitle: "Автоплатежи и подписки"
    ),
  ]

  static let sampleSections = [
    BankServiceSection(
      title: "Переводы",
      services: [
        BankService(title: "Между счетами", icon: "arrow.left.arrow.right", sheet: .deposit),
        BankService(title: "По номеру карты", icon: "creditcard.fill"),
        BankService(title: "В другую страну", icon: "globe.europe.africa.fill"),
        BankService(title: "По реквизитам", icon: "rublesign.circle.fill"),
        BankService(title: "По телефону", icon: "phone.fill", sheet: .transfer(recipient: nil)),
      ]
    ),
    BankServiceSection(
      title: "Платежи",
      services: [
        BankService(title: "Мобильная связь", icon: "iphone"),
        BankService(title: "ЖКХ", icon: "house.fill"),
        BankService(title: "Игры", icon: "gamecontroller.fill"),
        BankService(title: "Онлайн-сервисы", icon: "play.rectangle.fill"),
        BankService(title: "Интернет и ТВ", icon: "wifi"),
        BankService(title: "Штрафы", icon: "car.fill"),
        BankService(title: "Налоги", icon: "building.columns.fill"),
      ]
    ),
    BankServiceSection(
      title: "Действия",
      services: [
        BankService(title: "Запросить деньги", icon: "arrow.down.circle.fill"),
        BankService(title: "Снять наличные", icon: "banknote.fill"),
      ],
      showsAllButton: false
    ),
  ]
}
