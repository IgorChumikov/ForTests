import Foundation

/// Документ пользователя или близкого в разделе «Документы» профиля.
struct BankDocument: Identifiable, Hashable {
  /// Вид документа определяет цвет иконки.
  enum Kind: Hashable {
    case passport, foreignPassport
  }

  let id: Int
  let title: String
  let owner: String
  let kind: Kind
}

// MARK: - Samples

extension BankDocument {
  /// Документы владельца профиля и близкого; номеров и других данных нет.
  static let samples = [
    BankDocument(id: 1, title: "Паспорт РФ", owner: "Чумиков Игорь", kind: .passport),
    BankDocument(id: 2, title: "Загранпаспорт", owner: "CHUMIKOV IGOR", kind: .foreignPassport),
    BankDocument(id: 3, title: "Паспорт РФ", owner: "Лавринова Ольга", kind: .passport),
  ]
}
