import Foundation

/// Демо-поддержка: отвечает одной фразой после небольшой задержки, без сети.
struct BankDemoSupportService: BankSupportServiceProtocol {
  // MARK: - Constants

  private enum Constants {
    /// Вычисляется при каждом ответе, чтобы звучать на языке приложения.
    static var reply: String {
      String(localized: "Спасибо за обращение. В течение 10 минут будет дан ответ по вашему вопросу. Сейчас все менеджеры заняты. Ожидайте.")
    }
  }

  // MARK: - Private Properties

  private let delay: Duration

  // MARK: - Initialization

  init(delay: Duration = .seconds(1.2)) {
    self.delay = delay
  }

  // MARK: - Public Methods

  func reply(to message: String) async throws -> String {
    try await Task.sleep(for: delay)
    return Constants.reply
  }
}
