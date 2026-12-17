import SwiftUI

/// Операция по счёту. Отрицательная сумма — списание, положительная — зачисление.
struct BankEntry: Identifiable, Hashable {
  let id = UUID()
  let accountID: Int
  let title: String
  let category: String
  let amount: Int
  var date = Date.now
  /// SF Symbol в кружке слева от операции.
  var icon = "arrow.left.arrow.right"
  /// Цвет кружка или `nil` для нейтрального серого.
  var tint: Color?
  /// Начисленные за операцию баллы.
  var bonus = 0
  /// Счёт-получатель для перевода между своими счетами.
  var targetAccountID: Int?

  var isIncome: Bool { amount > 0 && !isInternalTransfer }
  var isExpense: Bool { amount < 0 && !isInternalTransfer }
  var isInternalTransfer: Bool { targetAccountID != nil }

  /// Сумма для списка: «+1 487 ₽», «−800 ₽», а перевод между своими счетами без знака.
  var formattedAmount: String {
    isInternalTransfer ? abs(amount).rubles : amount.signedRubles
  }
}

// MARK: - Samples

extension BankEntry {
  /// Тестовые операции за последние две недели до `now`; в демо это 1–15 января 2027.
  static func samples(relativeTo now: Date) -> [BankEntry] {
    let day: TimeInterval = 86_400
    let yesterday = now.addingTimeInterval(-day)
    return [
      BankEntry(
        accountID: 1,
        title: "Супермаркет у дома",
        category: "Супермаркеты",
        amount: -2400,
        date: now,
        icon: "cart.fill",
        tint: .orange,
        bonus: 24
      ),
      BankEntry(accountID: 0, title: "Пополнение", category: "Переводы", amount: 1487, date: now),
      BankEntry(
        accountID: 2,
        title: "Новая клиника",
        category: "Медицина",
        amount: -2150,
        date: yesterday,
        icon: "cross.fill",
        tint: .mint,
        bonus: 21
      ),
      BankEntry(
        accountID: 2,
        title: "Лавка подарков",
        category: "Различные товары",
        amount: -850,
        date: yesterday,
        icon: "shippingbox.fill",
        tint: .green,
        bonus: 8
      ),
      BankEntry(
        accountID: 0,
        title: "Себе в другой банк",
        category: "Переводы",
        amount: -800,
        date: yesterday,
        icon: "arrow.up.right",
        tint: .indigo
      ),
      BankEntry(
        accountID: 0,
        title: "Между своими счетами",
        category: "Переводы",
        amount: -88,
        date: yesterday,
        targetAccountID: 2
      ),
      BankEntry(
        accountID: 0,
        title: "Билеты на поезд",
        category: "Путешествия",
        amount: -10588,
        date: now.addingTimeInterval(-3 * day),
        icon: "tram.fill",
        tint: .blue,
        bonus: 105
      ),
      BankEntry(
        accountID: 1,
        title: "Кофейня",
        category: "Рестораны",
        amount: -390,
        date: now.addingTimeInterval(-4 * day),
        icon: "cup.and.saucer.fill",
        tint: .brown,
        bonus: 4
      ),
      BankEntry(
        accountID: 0,
        title: "Кэшбэк",
        category: "Бонусы",
        amount: 1200,
        date: now.addingTimeInterval(-4 * day),
        icon: "percent",
        tint: .purple
      ),
      BankEntry(
        accountID: 1,
        title: "Зарплата",
        category: "Доходы",
        amount: 68000,
        date: now.addingTimeInterval(-5 * day),
        icon: "briefcase.fill",
        tint: BankStyle.Colors.positive
      ),
      BankEntry(
        accountID: 1,
        title: "Аптека",
        category: "Медицина",
        amount: -640,
        date: now.addingTimeInterval(-2 * day),
        icon: "pills.fill",
        tint: .mint,
        bonus: 6
      ),
      BankEntry(
        accountID: 0,
        title: "Такси",
        category: "Транспорт",
        amount: -520,
        date: now.addingTimeInterval(-6 * day),
        icon: "car.fill",
        tint: .yellow,
        bonus: 5
      ),
      BankEntry(
        accountID: 1,
        title: "Подписка на музыку",
        category: "Развлечения",
        amount: -299,
        date: now.addingTimeInterval(-10 * day),
        icon: "music.note",
        tint: .pink,
        bonus: 3
      ),
      BankEntry(
        accountID: 0,
        title: "Кинотеатр",
        category: "Развлечения",
        amount: -900,
        date: now.addingTimeInterval(-13 * day),
        icon: "film.fill",
        tint: .red,
        bonus: 9
      ),
    ]
  }
}
