import Foundation

/// Операция по счёту. Отрицательная сумма — списание, положительная — зачисление.
struct BankEntry: Identifiable, Hashable {
  let id = UUID()
  let accountID: Int
  let title: String
  let category: String
  let amount: Int
  var date = Date.now

  var isIncome: Bool { amount > 0 }
}

// MARK: - Samples

extension BankEntry {
  /// Тестовые операции, привязанные к дате `now`.
  static func samples(relativeTo now: Date) -> [BankEntry] {
    let day: TimeInterval = 86_400
    return [
      BankEntry(accountID: 0, title: "В другой банк", category: "Переводы", amount: -800, date: now),
      BankEntry(accountID: 0, title: "Пополнение", category: "Доходы", amount: 1487, date: now),
      BankEntry(accountID: 1, title: "Супермаркет", category: "Покупки", amount: -2400, date: now),
      BankEntry(
        accountID: 0,
        title: "Билеты",
        category: "Путешествия",
        amount: -10588,
        date: now.addingTimeInterval(-2 * day)
      ),
      BankEntry(
        accountID: 1,
        title: "Зарплата",
        category: "Доходы",
        amount: 68000,
        date: now.addingTimeInterval(-7 * day)
      ),
    ]
  }
}
