import Foundation
import Observation

/// Переписка с поддержкой: история, черновик, отправка и ожидание ответа.
@MainActor
@Observable
final class ChatViewModel {
  /// Сообщения одного дня для разделителя с датой.
  struct Day: Identifiable, Equatable {
    var id: Date { date }
    let date: Date
    let messages: [BankChatMessage]
  }

  // MARK: - Public Properties

  var draft = ""
  private(set) var messages: [BankChatMessage]
  private(set) var isAwaitingReply = false

  var days: [Day] {
    let groups = Dictionary(grouping: messages) { calendar.startOfDay(for: $0.date) }
    return groups.keys.sorted().map { Day(date: $0, messages: groups[$0] ?? []) }
  }

  var canSend: Bool {
    !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
  }

  // MARK: - Private Properties

  private let supportService: any BankSupportServiceProtocol
  private let calendar: Calendar
  private let now: () -> Date
  private var replyTask: Task<Void, Never>?

  // MARK: - Initialization

  init(
    supportService: any BankSupportServiceProtocol = BankDemoSupportService(),
    messages: [BankChatMessage]? = nil,
    calendar: Calendar = .current,
    now: @escaping () -> Date = { .now }
  ) {
    self.supportService = supportService
    self.calendar = calendar
    self.now = now
    self.messages = messages ?? Self.sampleMessages(relativeTo: now(), calendar: calendar)
  }

  // MARK: - Public Methods

  /// Подпись дня по реальной дате: «Сегодня», «Вчера» или «14 января».
  func title(for date: Date) -> String {
    if calendar.isDate(date, inSameDayAs: now()) {
      return String(localized: "Сегодня")
    }
    if let yesterday = calendar.date(byAdding: .day, value: -1, to: now()),
      calendar.isDate(date, inSameDayAs: yesterday) {
      return String(localized: "Вчера")
    }
    return date.formatted(.dateTime.day().month(.wide).locale(BankAppLanguage.current.locale))
  }

  /// Отправляет черновик и очищает поле ввода.
  func sendDraft() {
    let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !text.isEmpty else { return }
    draft = ""
    send(text)
  }

  /// Отправляет текст кнопки-ссылки из сообщения поддержки.
  func sendAction(_ action: String) {
    send(action)
  }

  /// Ожидает завершения текущего ответа. Нужен тестам и превью.
  func waitForReply() async {
    await replyTask?.value
  }

  // MARK: - Private Methods

  private func send(_ text: String) {
    messages.append(BankChatMessage(author: .user, text: text, date: now()))
    replyTask?.cancel()
    replyTask = Task { [weak self] in
      await self?.requestReply(to: text)
    }
  }

  private func requestReply(to text: String) async {
    isAwaitingReply = true
    defer {
      // Отменённый запрос не сбрасывает индикатор: им уже управляет новый запрос.
      if !Task.isCancelled { isAwaitingReply = false }
    }
    do {
      let reply = try await supportService.reply(to: text)
      try Task.checkCancellation()
      messages.append(BankChatMessage(author: .support, text: reply, date: now()))
    } catch is CancellationError {
      // Новое сообщение заменило ожидание ответа на предыдущее.
    } catch {
      messages.append(
        BankChatMessage(
          author: .support,
          text: String(localized: "Не удалось получить ответ. Попробуйте ещё раз."),
          date: now()
        )
      )
    }
  }
}

// MARK: - Samples

extension ChatViewModel {
  static func sampleMessages(relativeTo now: Date, calendar: Calendar) -> [BankChatMessage] {
    func date(daysAgo days: Int, hour: Int, minute: Int) -> Date {
      let day = calendar.date(byAdding: .day, value: -days, to: now) ?? now
      return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day) ?? day
    }
    return [
      BankChatMessage(
        author: .support,
        text: String(localized: """
          **Полис можно оформить заранее**

          Стоимость страховки может вырасти уже весной. Купите полис сейчас \
          и выберите дату, с которой он начнёт действовать.

          В сервисе сравнения:

          • подберём варианты от нескольких страховых;
          • рассчитаем цену за пару минут с учётом вашей истории;
          • покажем итоговую сумму без скрытых комиссий.
          """),
        date: date(daysAgo: 4, hour: 16, minute: 34),
        action: String(localized: "Оформить полис")
      ),
      BankChatMessage(
        author: .support,
        text: String(localized: "Расскажите, что вы думаете о накопительном счёте. Это поможет нам стать лучше."),
        date: date(daysAgo: 1, hour: 16, minute: 13),
        action: String(localized: "Рассказать")
      ),
    ]
  }
}
