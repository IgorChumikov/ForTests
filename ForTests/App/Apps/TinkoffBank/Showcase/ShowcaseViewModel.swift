import SwiftUI

@MainActor @Observable final class ShowcaseViewModel {
  struct Row: Identifiable {
    let id = UUID()
    let items: [BankService]
    var height = BankStyle.Size.featureRegular
  }

  var showsGift = false
  let gift = BankService(
    title: "Подарок близким", icon: "gift.fill",
    subtitle: "Отправьте яркую карту, открытку или акцию компании", tint: .orange)
  let services = [
    BankService(title: "Безопасность", icon: "shield.lefthalf.filled"),
    BankService(title: "Найти банкомат", icon: "mappin.and.ellipse"),
    BankService(title: "Заказать справку", icon: "doc.text.fill"),
    BankService(title: "Все сервисы", icon: "ellipsis"),
  ]
  let rows: [Row]
  let more = [
    BankService(
      title: "Работа", icon: "briefcase.fill", subtitle: "Вакансии банка и партнёров",
      tint: BankStyle.Colors.brand),
    BankService(
      title: "Подарки", icon: "gift.fill", subtitle: "Приятно для близких",
      tint: BankStyle.Colors.negative),
    BankService(
      title: "Обучение", icon: "graduationcap.fill", subtitle: "Курсы и стажировки",
      tint: BankStyle.Colors.decorPurple),
  ]

  init() {
    func product(_ title: String, _ icon: String, _ subtitle: String? = nil) -> BankService {
      BankService(title: title, icon: icon, subtitle: subtitle)
    }
    rows = [
      Row(items: [product("Копить", "lock.square.stack.fill", "Вклады, накопительные счета и инвестиционные продукты")]),
      Row(
        items: [product("Инвестировать", "chart.bar.fill"), product("Взять деньги", "banknote.fill")],
        height: BankStyle.Size.featureCompact),
      Row(items: [product("Оформить карту", "creditcard.fill"), product("Страхование", "shield.fill")]),
      Row(items: [product("Банк для близких", "heart.fill", "Совместный счёт, детская карта и допкарты")]),
      Row(items: [product("Для бизнеса", "building.2.fill"), product("Госвыплаты", "building.columns.fill")]),
      Row(items: [product("Сим-карта", "simcard.fill", "Защита от мошенников и бесплатные минуты")]),
    ]
  }

  var catalog: [BankService] { services.dropLast() + rows.flatMap(\.items) + more }
}
