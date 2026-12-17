import Foundation

/// Настройки отдельной карты: блокировка, заморозка, лимит и способы оплаты.
struct BankCardSettings: Hashable {
  var isBlocked = false
  /// Временная заморозка: оплата невозможна, но карту можно разморозить в любой момент.
  var isFrozen = false
  /// Лимит трат в месяц в рублях или `nil`, если лимита нет.
  var monthlyLimit: Int?
  var isPinRequired = true
  var isOnlinePaymentEnabled = true
  var isCashWithdrawalEnabled = true
  var isFacePayEnabled = false
}

/// Демонстрационные реквизиты карты. Не являются настоящими платёжными данными:
/// номер начинается с 9999, такой диапазон не выдаётся платёжными системами.
struct BankCardRequisites: Hashable {
  // MARK: - Constants

  private enum Constants {
    static let demoPrefix = "9999"
    static let groupRange = 10_000
    static let cvcRange = 1000
    static let monthCount = 12
    static let expiryYear = 29
  }

  // MARK: - Public Properties

  let number: String
  let expiry: String
  let cvc: String

  // MARK: - Initialization

  /// Реквизиты выводятся из последних цифр карты, поэтому не меняются между запусками.
  init(digits: String) {
    let seed = Int(digits) ?? 0
    let middle = [7919, 104_729].map { multiplier in
      String(format: "%04d", seed * multiplier % Constants.groupRange)
    }
    number = ([Constants.demoPrefix] + middle + [digits]).joined(separator: " ")
    expiry = String(format: "%02d/%02d", seed % Constants.monthCount + 1, Constants.expiryYear)
    cvc = String(format: "%03d", seed * 31 % Constants.cvcRange)
  }
}
