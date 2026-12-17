import Foundation

/// Счёт пользователя с привязанными картами и настройками.
struct BankAccount: Identifiable, Hashable {
  let id: Int
  var name: String
  var balance: Int
  var cards: [String] = []
  var icon = "rublesign.circle.fill"
  var bonus = 0
  /// Баллы программы лояльности, показываются тёмным бейджем.
  var points = 0
  /// Доход по счёту в рублях, показывается зелёным бейджем.
  var income = 0
  /// Доходность в процентах, дописывается к доходу.
  var yieldPercent: Double?
  /// Счёт подтверждён: зелёная галочка на иконке.
  var isVerified = false
  var isAutoDepositEnabled = false
  var isRoundingEnabled = false
  var isBlocked = false
}

// MARK: - Formatting

extension BankAccount {
  /// Доход для бейджа: «+253 ₽» или «+7 ₽ · 10,27 %».
  var incomeText: String? {
    guard income > 0 else { return nil }
    guard let yieldPercent else { return income.signedRubles }
    let percent = (yieldPercent / 100).formatted(
      .percent.precision(.fractionLength(2)).locale(Locale(identifier: "ru_RU"))
    )
    return "\(income.signedRubles) · \(percent)"
  }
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
    BankAccount(id: 2, name: "Дебетовая карта", balance: 676_695, cards: ["8844"], points: 101),
    BankAccount(id: 3, name: "Накопительный счёт", balance: 50000, icon: "tray.and.arrow.up.fill", income: 253),
    BankAccount(id: 4, name: "Инвестиции", balance: 83, icon: "briefcase.fill", income: 7, yieldPercent: 10.27),
    BankAccount(id: 5, name: "Цифровой счёт", balance: 0, icon: "cube.transparent.fill"),
    BankAccount(id: 6, name: "Платёжный счёт", balance: 120, cards: ["9392", "8373"], isVerified: true),
  ]
}
