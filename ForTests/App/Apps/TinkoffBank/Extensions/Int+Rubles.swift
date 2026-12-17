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

  /// Сумма со знаком и типографским минусом: «+1 487 ₽», «−800 ₽», «0 ₽».
  var signedRubles: String {
    switch signum() {
    case 1: "+" + rubles
    case -1: "\u{2212}" + (-self).rubles
    default: rubles
    }
  }
}
