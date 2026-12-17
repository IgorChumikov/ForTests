import Foundation
import Testing
@testable import TinkoffBank

@MainActor
struct ChatViewModelTests {
  // MARK: - Private Methods

  private func makeSUT(
    service: StubSupportService = StubSupportService(),
    messages: [BankChatMessage] = []
  ) -> ChatViewModel {
    ChatViewModel(
      supportService: service,
      messages: messages,
      calendar: TestClock.calendar,
      now: { TestClock.now }
    )
  }

  // MARK: - Tests

  @Test func sendDraftAppendsMessageAndReply() async {
    // Given
    let sut = makeSUT()
    sut.draft = "  Привет  "

    // When
    sut.sendDraft()
    await sut.waitForReply()

    // Then
    #expect(sut.draft.isEmpty)
    #expect(sut.messages.map(\.text) == ["Привет", "Ответ"])
    #expect(sut.messages.map(\.author) == [.user, .support])
    #expect(!sut.isAwaitingReply)
  }

  @Test func whitespaceDraftIsNotSent() {
    // Given
    let sut = makeSUT()
    sut.draft = " \n "

    // When
    sut.sendDraft()

    // Then
    #expect(!sut.canSend)
    #expect(sut.messages.isEmpty)
  }

  @Test func failedReplyShowsErrorMessage() async {
    // Given
    let sut = makeSUT(service: StubSupportService(result: .failure(.init())))

    // When
    sut.sendAction("Оформить полис")
    await sut.waitForReply()

    // Then
    #expect(sut.messages.last?.author == .support)
    #expect(sut.messages.last?.text.hasPrefix("Не удалось") == true)
    #expect(!sut.isAwaitingReply)
  }

  @Test func messagesAreGroupedByDay() {
    // Given
    let sut = makeSUT(messages: [
      BankChatMessage(author: .support, text: "1", date: TestClock.date(daysAgo: 3)),
      BankChatMessage(author: .user, text: "2", date: TestClock.now),
      BankChatMessage(author: .support, text: "3", date: TestClock.now),
    ])

    // When
    let days = sut.days

    // Then
    #expect(days.count == 2)
    #expect(days.map { $0.messages.count } == [1, 2])
  }

  @Test func dayTitlesUseTodayAndYesterday() {
    let sut = makeSUT()

    #expect(sut.title(for: TestClock.now) == "Сегодня")
    #expect(sut.title(for: TestClock.date(daysAgo: 1)) == "Вчера")
    #expect(sut.title(for: TestClock.date(daysAgo: 3)) != "Вчера")
  }
}
