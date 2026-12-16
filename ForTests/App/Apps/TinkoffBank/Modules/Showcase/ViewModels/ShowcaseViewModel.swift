import Foundation
import Observation

/// Содержимое вкладки «Витрина»: промо, сервисы, продукты и раздел «Ещё».
@MainActor
@Observable
final class ShowcaseViewModel {
  /// Ряд карточек: одна широкая или две половинные одной высоты.
  struct Row: Identifiable {
    var id: String { items.map(\.id).joined(separator: "|") }
    let items: [BankService]
    var height = BankStyle.Size.featureRegular
  }

  // MARK: - Public Properties

  var isGiftPresented = false
  var isSearchPresented = false
  let gift = BankService(
    title: "Подарок близким",
    icon: "gift.fill",
    subtitle: "Отправьте яркую карту, открытку или акцию компании",
    tint: .orange
  )
  let services = ShowcaseViewModel.sampleServices
  let allServicesShortcut = BankService(title: "Все сервисы", icon: "ellipsis")
  let rows = ShowcaseViewModel.sampleRows
  let moreServices = ShowcaseViewModel.sampleMoreServices

  /// Все сервисы для поиска и экрана «Все сервисы».
  var catalog: [BankService] {
    services + rows.flatMap(\.items) + moreServices
  }
}

// MARK: - Samples

extension ShowcaseViewModel {
  static let sampleServices = [
    BankService(title: "Безопасность", icon: "shield.lefthalf.filled"),
    BankService(title: "Найти банкомат", icon: "mappin.and.ellipse"),
    BankService(title: "Заказать справку", icon: "doc.text.fill"),
  ]

  static let sampleRows = [
    Row(items: [
      BankService(
        title: "Копить",
        icon: "lock.square.stack.fill",
        subtitle: "Вклады, накопительные счета и инвестиционные продукты"
      )
    ]),
    Row(
      items: [
        BankService(title: "Инвестировать", icon: "chart.bar.fill"),
        BankService(title: "Взять деньги", icon: "banknote.fill"),
      ],
      height: BankStyle.Size.featureCompact
    ),
    Row(items: [
      BankService(title: "Оформить карту", icon: "creditcard.fill"),
      BankService(title: "Страхование", icon: "shield.fill"),
    ]),
    Row(items: [
      BankService(
        title: "Банк для близких",
        icon: "heart.fill",
        subtitle: "Совместный счёт, детская карта и допкарты"
      )
    ]),
    Row(items: [
      BankService(title: "Для бизнеса", icon: "building.2.fill"),
      BankService(title: "Госвыплаты", icon: "building.columns.fill"),
    ]),
    Row(items: [
      BankService(
        title: "Сим-карта",
        icon: "simcard.fill",
        subtitle: "Защита от мошенников и бесплатные минуты"
      )
    ]),
  ]

  static let sampleMoreServices = [
    BankService(
      title: "Работа",
      icon: "briefcase.fill",
      subtitle: "Вакансии банка и партнёров",
      tint: BankStyle.Colors.brand
    ),
    BankService(
      title: "Подарки",
      icon: "gift.fill",
      subtitle: "Приятно для близких",
      tint: BankStyle.Colors.negative
    ),
    BankService(
      title: "Обучение",
      icon: "graduationcap.fill",
      subtitle: "Курсы и стажировки",
      tint: BankStyle.Colors.decorPurple
    ),
  ]
}
