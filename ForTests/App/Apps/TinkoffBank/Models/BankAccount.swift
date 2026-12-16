import Foundation

/// Счёт пользователя с привязанными картами и настройками.
struct BankAccount: Identifiable, Hashable {
  let id: Int
  var name: String
  var balance: Int
  var cards: [String] = []
  var icon = "rublesign.circle.fill"
  var bonus = 0
  var isAutoDepositEnabled = false
  var isRoundingEnabled = false
  var isBlocked = false
}

// MARK: - Samples

extension BankAccount {
  static let samples = [
    BankAccount(
      id: 0,
      name: "Получка",
      balance: 5000,
      cards: ["1906", "1184", "2715", "9342"],
      bonus: 63
    ),
    BankAccount(id: 1, name: "Основной", balance: 12800, cards: ["0724"]),
    BankAccount(id: 2, name: "Дебетовая карта", balance: 676_695, cards: ["8844"]),
    BankAccount(id: 3, name: "Накопительный счёт", balance: 50000, icon: "house.fill"),
    BankAccount(id: 4, name: "Инвестиции", balance: 83, icon: "chart.line.uptrend.xyaxis"),
    BankAccount(id: 5, name: "Цифровой счёт", balance: 0, icon: "bitcoinsign.circle"),
    BankAccount(id: 6, name: "Платёжный счёт", balance: 120, cards: ["9392", "8373"]),
  ]
}
