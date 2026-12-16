import SwiftUI

@MainActor @Observable final class ChatViewModel {
  var draft = ""
  private(set) var messages: [BankChatMessage]
  private(set) var isTyping = false
  /// Задержка демо-ответа ассистента.
  var replyDelay: Duration = .seconds(1.2)

  init(now: Date = .now) {
    let calendar = Calendar.current
    func daysAgo(_ days: Int, hour: Int, minute: Int) -> Date {
      let day = calendar.date(byAdding: .day, value: -days, to: now) ?? now
      return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day) ?? day
    }
    messages = [
      BankChatMessage(
        author: .support,
        text: """
          **Полис можно оформить заранее**

          Стоимость страховки может вырасти в следующем году. Купите полис сейчас \
          и выберите дату, с которой он начнёт действовать.

          В сервисе сравнения:

          • подберём варианты от нескольких страховых;
          • рассчитаем цену за пару минут с учётом вашей истории;
          • покажем итоговую сумму без скрытых комиссий.
          """,
        date: daysAgo(17, hour: 16, minute: 34), action: "Оформить полис"),
      BankChatMessage(
        author: .support,
        text: "Расскажите, что вы думаете о накопительном счёте. Это поможет нам стать лучше.",
        date: daysAgo(8, hour: 16, minute: 13), action: "Рассказать"),
    ]
  }

  /// Сообщения, сгруппированные по дням для разделителей с датой.
  var days: [(date: Date, messages: [BankChatMessage])] {
    let calendar = Calendar.current
    let groups = Dictionary(grouping: messages) { calendar.startOfDay(for: $0.date) }
    return groups.keys.sorted().map { ($0, groups[$0] ?? []) }
  }

  var canSend: Bool { !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

  func send() {
    let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !text.isEmpty else { return }
    messages.append(BankChatMessage(author: .user, text: text))
    draft = ""
    Task { await reply() }
  }

  func handle(action: String) {
    messages.append(BankChatMessage(author: .user, text: action))
    Task { await reply() }
  }

  private func reply() async {
    isTyping = true
    try? await Task.sleep(for: replyDelay)
    isTyping = false
    messages.append(
      BankChatMessage(
        author: .support,
        text: "Спасибо! Это демо-чат: ответы ассистента сгенерированы на устройстве."))
  }
}
