import Foundation

/// Демо-поддержка: отвечает одной фразой после небольшой задержки, без сети.
struct BankDemoSupportService: BankSupportServiceProtocol {
  // MARK: - Constants

  private enum Constants {
    static let reply = "Спасибо! Это демо-чат: ответы ассистента сгенерированы на устройстве."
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
