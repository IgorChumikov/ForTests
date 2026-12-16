import Foundation

extension Int {
  /// Сумма в рублях без копеек в русской локали: «5 000 ₽».
  var rubles: String {
    formatted(
      .currency(code: "RUB")
        .precision(.fractionLength(0))
        .locale(Locale(identifier: "ru_RU"))
    )
  }
}
