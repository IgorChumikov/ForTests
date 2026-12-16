import SwiftUI

@MainActor @Observable final class PaymentsViewModel {
  var query = ""
  private(set) var favorites: [BankService]
  /// Шаблоны, предложенные банком: голубой фон и крестик.
  private(set) var suggestedFavorites: Set<String>
  let quickLinks = [
    BankService(title: "На оплату", icon: "doc.text.fill", subtitle: "Счета, штрафы и налоги"),
    BankService(
      title: "Регулярные", icon: "arrow.triangle.2.circlepath",
      subtitle: "Автоплатежи и подписки"),
  ]
  let contacts = [
    BankContact(name: "Себе", symbol: "person.fill", color: BankStyle.Colors.decorOrange),
    BankContact(name: "Анна", symbol: "face.smiling.inverse", color: BankStyle.Colors.decorPurple),
    BankContact(name: "Мария Петрова"),
    BankContact(name: "Дмитрий Иванов"),
    BankContact(name: "Виктор Смирнов", color: .teal, isClient: false),
    BankContact(name: "Татьяна", color: .indigo),
  ]
  let sections: [BankServiceSection]

  init() {
    let transfers = [
      BankService(title: "Между счетами", icon: "arrow.left.arrow.right", sheet: .deposit),
      BankService(title: "По номеру карты", icon: "creditcard.fill"),
      BankService(title: "В другую страну", icon: "globe.europe.africa.fill"),
      BankService(title: "По реквизитам", icon: "rublesign.circle.fill"),
      BankService(title: "По телефону", icon: "phone.fill", sheet: .transfer),
    ]
    let payments = [
      BankService(title: "Мобильная связь", icon: "iphone"),
      BankService(title: "ЖКХ", icon: "house.fill"),
      BankService(title: "Игры", icon: "gamecontroller.fill"),
      BankService(title: "Онлайн-сервисы", icon: "play.rectangle.fill"),
      BankService(title: "Интернет и ТВ", icon: "wifi"),
      BankService(title: "Штрафы", icon: "car.fill"),
      BankService(title: "Налоги", icon: "building.columns.fill"),
    ]
    let actions = [
      BankService(title: "Запросить деньги", icon: "arrow.down.circle.fill"),
      BankService(title: "Снять наличные", icon: "banknote.fill"),
    ]
    sections = [
      BankServiceSection(title: "Переводы", services: transfers),
      BankServiceSection(title: "Платежи", services: payments),
      BankServiceSection(title: "Действия", services: actions, showsAll: false),
    ]
    favorites = [
      BankService(
        title: "Копилка → Получка", icon: "arrow.left.arrow.right", sheet: .deposit),
      BankService(title: "Получка → Дебетовая", icon: "arrow.left.arrow.right", sheet: .deposit),
      BankService(
        title: "Зарубежный банк", icon: "globe", subtitle: "Шаблон перевода",
        tint: BankStyle.Colors.positive),
      BankService(
        title: "Анна М.", icon: "checkmark.circle.fill", subtitle: "Перевод по телефону",
        tint: BankStyle.Colors.positive),
    ]
    suggestedFavorites = ["Копилка → Получка", "Получка → Дебетовая"]
  }

  var allServices: [BankService] { favorites + quickLinks + sections.flatMap(\.services) }

  var searchResults: [BankService] {
    let trimmed = query.trimmingCharacters(in: .whitespaces)
    guard !trimmed.isEmpty else { return [] }
    var seen = Set<String>()
    return allServices.filter {
      $0.title.localizedCaseInsensitiveContains(trimmed) && seen.insert($0.id).inserted
    }
  }

  func isSuggested(_ service: BankService) -> Bool { suggestedFavorites.contains(service.id) }

  func removeFavorite(_ service: BankService) {
    favorites.removeAll { $0.id == service.id }
    suggestedFavorites.remove(service.id)
  }
}
