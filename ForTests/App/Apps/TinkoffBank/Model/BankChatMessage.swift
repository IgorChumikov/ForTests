import Foundation

struct BankChatMessage: Identifiable, Hashable {
  enum Author: Hashable { case support, user }
  let id = UUID()
  let author: Author
  /// Markdown-текст сообщения.
  let text: String
  var date = Date.now
  /// Кнопка-ссылка в нижней части сообщения поддержки.
  var action: String?
}
