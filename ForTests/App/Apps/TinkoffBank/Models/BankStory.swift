import Foundation

/// Сторис на главном экране.
struct BankStory: Identifiable, Hashable {
  var id: String { title }
  let title: String
  /// Крупная иллюстрация на фоне.
  let image: String
  /// Маленькая иконка в левом верхнем углу.
  let icon: String
  /// Сторис открывает подборку покупок, а не путешествий.
  var isShopping = false
}

// MARK: - Samples

extension BankStory {
  static let samples = [
    BankStory(title: "Сервисы и продукты", image: "wallet.bifold.fill", icon: "creditcard.fill"),
    BankStory(title: "Ближайшие банкоматы", image: "map.fill", icon: "mappin.circle.fill"),
    BankStory(title: "Выходные в Париже", image: "mountain.2.fill", icon: "airplane"),
    BankStory(title: "Маршруты Рима", image: "building.columns.fill", icon: "map.fill"),
    BankStory(title: "Скидки недели", image: "gift.fill", icon: "bag.fill", isShopping: true),
  ]
}
