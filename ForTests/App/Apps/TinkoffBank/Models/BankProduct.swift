import SwiftUI

/// Товар партнёра в «Городе».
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

  /// Скидка в процентах, если есть старая цена выше текущей.
  var discount: Int? {
    guard let oldPrice, oldPrice > price else { return nil }
    return Int((Double(oldPrice - price) / Double(oldPrice) * 100).rounded())
  }
}
