import Foundation

/// Сообщение в чате поддержки.
struct BankChatMessage: Identifiable, Hashable {
  enum Author: Hashable {
    case support
    case user
  }

  let id = UUID()
  let author: Author
  /// Markdown-текст сообщения.
  let text: String
  var date = Date.now
  /// Кнопка-ссылка в нижней части сообщения поддержки.
  var action: String?
}
