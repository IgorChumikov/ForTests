import Foundation

/// Тема справки в разделе «Помощь» профиля.
struct BankHelpTopic: Identifiable, Hashable {
  var id: String { title }
  let title: String
  let subtitle: String
  let icon: String
  /// Тема открывает экран карты вместо справки.
  var opensCard = false
}

// MARK: - Samples

extension BankHelpTopic {
  static let samples = [
    BankHelpTopic(title: "Детали карты", subtitle: "Настройки, ПИН, реквизиты", icon: "creditcard.fill", opensCard: true),
    BankHelpTopic(title: "О кредитке", subtitle: "Льготный период и тариф", icon: "sparkles.rectangle.stack.fill"),
    BankHelpTopic(title: "Переводы и платежи", subtitle: "Узнать условия", icon: "circle.circle.fill"),
    BankHelpTopic(title: "Pro и Premium", subtitle: "Какие бонусы есть", icon: "gift.fill"),
  ]
}
