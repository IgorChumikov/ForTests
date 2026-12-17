import Foundation

/// Счёт пользователя с привязанными картами и настройками.
struct BankAccount: Identifiable, Hashable {
  let id: Int
  var name: String
  /// Целые рубли остатка: по ним проверяются переводы и пополнения.
  var balance: Int
  /// Копейки остатка, 0...99. Операции демо-банка идут в целых рублях, копейки не меняются.
  var kopecks = 0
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
  /// Остаток для показа: «120 445,25 ₽» или «650 000 ₽», если копеек нет.
  var balanceText: String {
    guard kopecks != 0 else { return balance.rubles }
    let amount = Decimal(balance) + Decimal(kopecks) / 100
    return amount.formatted(
      .currency(code: "RUB")
        .precision(.fractionLength(2))
        .locale(Locale(identifier: "ru_RU"))
    )
  }

  /// Остаток в долларах для английского интерфейса: «≈ $1,392.43». На русском — `nil`.
  ///
  /// Курс фиксированный и вымышленный: приложение не обращается к реальным банковским API.
  var dollarText: String? { dollarText(in: .current) }

  /// Сумма в долларах для выбранного языка: `nil`, если язык доллары не показывает.
  func dollarText(in language: BankAppLanguage) -> String? {
    guard language.showsDollarAmounts else { return nil }
    let rubles = Decimal(balance) + Decimal(kopecks) / 100
    let dollars = (rubles / Self.rublesPerDollar).formatted(
      .currency(code: "USD")
        .precision(.fractionLength(2))
        .locale(Locale(identifier: "en_US"))
    )
    return "≈ " + dollars
  }

  /// Курс для пересчёта остатков в доллары.
  static let rublesPerDollar: Decimal = 90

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
      balance: 125_318,
      kopecks: 47,
      cards: ["1906"],
      bonus: 63
    ),
    BankAccount(id: 1, name: "Основной", balance: 120_445, kopecks: 25, cards: ["0724"]),
    BankAccount(id: 2, name: "Дебетовая карта", balance: 676_695, cards: ["8844"], points: 101),
    BankAccount(id: 3, name: "Накопительный счёт", balance: 650_000, icon: "tray.and.arrow.up.fill", income: 253),
    BankAccount(id: 4, name: "Инвестиции", balance: 245_000, icon: "briefcase.fill", income: 7, yieldPercent: 10.27),
    BankAccount(id: 5, name: "Цифровой счёт", balance: 366_000, kopecks: 45, icon: "cube.transparent.fill"),
    BankAccount(id: 6, name: "Платёжный счёт", balance: 45_000, cards: ["9392", "8373"], isVerified: true),
  ]
}
