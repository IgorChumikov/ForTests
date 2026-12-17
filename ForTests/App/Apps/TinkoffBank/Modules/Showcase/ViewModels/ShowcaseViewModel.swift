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
    title: String(localized: "Подарок близким"),
    icon: "gift.fill",
    subtitle: String(localized: "Отправьте яркую карту, открытку или акцию компании"),
    tint: .orange
  )
  let services = ShowcaseViewModel.sampleServices
  let allServicesShortcut = BankService(title: String(localized: "Все сервисы"), icon: "ellipsis")
  let rows = ShowcaseViewModel.sampleRows
  let moreServices = ShowcaseViewModel.sampleMoreServices

  /// Все сервисы для поиска и экрана «Все сервисы».
  var catalog: [BankService] {
    services + rows.flatMap(\.items) + moreServices
  }
}

// MARK: - Samples

extension ShowcaseViewModel {
  nonisolated static var sampleServices: [BankService] { [
    BankService(title: String(localized: "Безопасность"), icon: "shield.lefthalf.filled"),
    BankService(title: String(localized: "Найти банкомат"), icon: "mappin.and.ellipse"),
    BankService(title: String(localized: "Заказать справку"), icon: "doc.text.fill"),
  ] }

  nonisolated static var sampleRows: [Row] { [
    Row(items: [
      BankService(
        title: String(localized: "Копить"),
        icon: "lock.square.stack.fill",
        subtitle: String(localized: "Вклады, накопительные счета и инвестиционные продукты")
      )
    ]),
    Row(
      items: [
        BankService(title: String(localized: "Инвестировать"), icon: "chart.bar.fill"),
        BankService(title: String(localized: "Взять деньги"), icon: "banknote.fill"),
      ],
      height: BankStyle.Size.featureCompact
    ),
    Row(items: [
      BankService(title: String(localized: "Оформить карту"), icon: "creditcard.fill"),
      BankService(title: String(localized: "Страхование"), icon: "shield.fill"),
    ]),
    Row(items: [
      BankService(
        title: String(localized: "Банк для близких"),
        icon: "heart.fill",
        subtitle: String(localized: "Совместный счёт, детская карта и допкарты")
      )
    ]),
    Row(items: [
      BankService(title: String(localized: "Для бизнеса"), icon: "building.2.fill"),
      BankService(title: String(localized: "Госвыплаты"), icon: "building.columns.fill"),
    ]),
    Row(items: [
      BankService(
        title: String(localized: "Сим-карта"),
        icon: "simcard.fill",
        subtitle: String(localized: "Защита от мошенников и бесплатные минуты")
      )
    ]),
  ] }

  nonisolated static var sampleMoreServices: [BankService] { [
    BankService(
      title: String(localized: "Работа"),
      icon: "briefcase.fill",
      subtitle: String(localized: "Вакансии банка и партнёров"),
      tint: BankStyle.Colors.brand
    ),
    BankService(
      title: String(localized: "Подарки"),
      icon: "gift.fill",
      subtitle: String(localized: "Приятно для близких"),
      tint: BankStyle.Colors.negative
    ),
    BankService(
      title: String(localized: "Обучение"),
      icon: "graduationcap.fill",
      subtitle: String(localized: "Курсы и стажировки"),
      tint: BankStyle.Colors.decorPurple
    ),
  ] }
}
