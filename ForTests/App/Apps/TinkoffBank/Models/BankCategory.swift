import SwiftUI

/// Категория кэшбэка: сервис, максимальный процент и цвет карточки.
struct BankCategory: Identifiable, Hashable {
  var id: String { service.id }
  let service: BankService
  let cashback: Int
  let fill: Color
}
