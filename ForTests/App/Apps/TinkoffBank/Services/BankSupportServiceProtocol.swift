import Foundation

/// Источник ответов поддержки в чате.
protocol BankSupportServiceProtocol: Sendable {
  /// Возвращает ответ на сообщение пользователя.
  /// - Parameter message: Текст, отправленный пользователем.
  /// - Returns: Текст ответа в Markdown.
  /// - Throws: `CancellationError`, если ожидание ответа отменено.
  func reply(to message: String) async throws -> String
}
