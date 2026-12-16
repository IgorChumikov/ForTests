@testable import TinkoffBank

/// Поддержка, которая сразу отвечает заданным текстом или ошибкой.
struct StubSupportService: BankSupportServiceProtocol {
  struct Failure: Error {}

  var result: Result<String, Failure> = .success("Ответ")

  func reply(to message: String) async throws -> String {
    try result.get()
  }
}
