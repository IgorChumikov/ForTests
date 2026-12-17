import Foundation

/// Карточка блока «Получайте больше выгоды».
struct BankRewardOffer: Identifiable, Hashable {
  let id = UUID()
  let title: String
  /// Категория для фильтра или `nil`, если предложение общее.
  var category: String?
  let marks: [BankMark]
}
