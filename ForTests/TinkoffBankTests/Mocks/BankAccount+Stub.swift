@testable import TinkoffBank

extension BankAccount {
  /// Три счёта с известными балансами: Получка 1000, Основной 500, Копилка 0.
  static let stubs = [
    BankAccount(id: 0, name: "Получка", balance: 1000, cards: ["1000"]),
    BankAccount(id: 1, name: "Основной", balance: 500),
    BankAccount(id: 2, name: "Копилка", balance: 0),
  ]
}

extension BankEntry {
  /// Операции текущего и прошлого месяца по двум счетам.
  static let stubs = [
    BankEntry(accountID: 0, title: "Кафе", category: "Рестораны", amount: -300, date: TestClock.now),
    BankEntry(accountID: 0, title: "Такси", category: "Транспорт", amount: -200, date: TestClock.now),
    BankEntry(accountID: 1, title: "Супермаркет", category: "Рестораны", amount: -100, date: TestClock.date(daysAgo: 1)),
    BankEntry(accountID: 0, title: "Зарплата", category: "Доходы", amount: 5000, date: TestClock.date(daysAgo: 2)),
    BankEntry(accountID: 0, title: "Отель", category: "Путешествия", amount: -9000, date: TestClock.date(daysAgo: 40)),
  ]
}
