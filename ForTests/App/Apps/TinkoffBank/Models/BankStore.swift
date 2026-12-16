import SwiftUI

/// Магазин с доставкой и процентом кэшбэка.
struct BankStore: Identifiable, Hashable {
  var id: String { name }
  let name: String
  let color: Color
  let cashback: Int
  let delivery: String
}
