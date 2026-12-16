import SwiftUI

struct BankProduct: Identifiable, Hashable {
  var id: String { name }
  let name: String
  let seller: String
  let price: Int
  var oldPrice: Int?
  /// Баллы кэшбэка, показываются зелёной плашкой.
  var points: Int?
  let symbol: String
  var tint = BankStyle.Colors.decorOrange
  var discount: Int? {
    guard let oldPrice, oldPrice > price else { return nil }
    return Int((Double(oldPrice - price) / Double(oldPrice) * 100).rounded())
  }
}

struct BankStore: Identifiable, Hashable {
  var id: String { name }
  let name: String
  let color: Color
  let cashback: Int
  let delivery: String
}

struct BankCategory: Identifiable, Hashable {
  var id: String { service.id }
  let service: BankService
  let cashback: Int
  let fill: Color
}
