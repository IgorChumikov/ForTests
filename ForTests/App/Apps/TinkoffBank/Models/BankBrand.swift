import SwiftUI

/// Партнёр в блоке «Популярные бренды».
struct BankBrand: Identifiable, Hashable {
  let name: String
  let category: String
  /// Размер кэшбэка на плашке: «10%» или «300 ₽».
  let cashback: String
  let mark: BankMark

  var id: String { name }
}
