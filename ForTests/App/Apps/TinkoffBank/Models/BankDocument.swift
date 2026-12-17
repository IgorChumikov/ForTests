import Foundation

/// Документ пользователя или близкого в разделе «Документы» профиля.
struct BankDocument: Identifiable, Hashable {
  /// Вид документа определяет цвет иконки.
  enum Kind: Hashable {
    case passport, foreignPassport
  }

  var id: String { title + owner }
  let title: String
  let owner: String
  let kind: Kind
}

// MARK: - Samples

extension BankDocument {
  /// Вымышленные владельцы: реальные данные в демо не используются.
  static let samples = [
    BankDocument(title: "Паспорт РФ", owner: "Игорь Демидов", kind: .passport),
    BankDocument(title: "Паспорт РФ", owner: "Анна Демидова", kind: .passport),
    BankDocument(title: "Загранпаспорт", owner: "ANNA DEMIDOVA", kind: .foreignPassport),
  ]
}
