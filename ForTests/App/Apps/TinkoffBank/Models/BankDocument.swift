import Foundation

/// Документ пользователя или близкого в разделе «Документы» профиля.
struct BankDocument: Identifiable, Hashable {
  /// Вид документа определяет цвет иконки.
  enum Kind: Hashable {
    case passport, foreignPassport
  }

  let id: Int
  let title: String
  let kind: Kind
}

// MARK: - Samples

extension BankDocument {
  /// Документы без имён владельцев: реальные данные в демо не используются.
  static let samples = [
    BankDocument(id: 1, title: "Паспорт РФ", kind: .passport),
    BankDocument(id: 2, title: "Загранпаспорт", kind: .foreignPassport),
    BankDocument(id: 3, title: "Паспорт РФ", kind: .passport),
  ]
}
