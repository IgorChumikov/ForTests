import Foundation
import SwiftUI

struct BankAccount: Identifiable {
  let id: Int
  var name: String
  var balance: Int
  var cards: [String] = []
  var icon = "rublesign.circle.fill"
  var bonus = 0
  var autoDeposit = false
  var rounding = false
  var blocked = false
}
extension Int {
  var rubles: String {
    formatted(
      .currency(code: "RUB").precision(.fractionLength(0)).locale(Locale(identifier: "ru_RU")))
  }
}
