import SwiftUI

/// Сообщение чата: у поддержки серый пузырь с подписью и кнопкой-ссылкой, у пользователя синий.
struct BankChatBubble: View {
  let message: BankChatMessage
  var authorTitle = "Ассистент поддержки"
  var onAction: (String) -> Void = { _ in }
  private var isSupport: Bool { message.author == .support }
  var body: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.small) {
      if isSupport {
        BankAssistantAvatar(size: BankStyle.Size.chatAvatar)
      } else {
        Spacer(minLength: 0)
      }
      VStack(alignment: .leading, spacing: BankStyle.Spacing.compact) {
        if isSupport {
          HStack(spacing: BankStyle.Spacing.compact) {
            Text(authorTitle).foregroundStyle(BankStyle.Colors.accent)
            Text(message.date, format: .dateTime.day().month(.wide)).foregroundStyle(.secondary)
          }.font(BankStyle.Typography.caption).lineLimit(1)
        }
        Text(markdown).font(BankStyle.Typography.body)
          .foregroundStyle(isSupport ? Color.primary : .white)
          .tint(isSupport ? BankStyle.Colors.accent : .white)
        footer
      }
      .padding(.horizontal, BankStyle.Spacing.medium)
      .padding(.vertical, BankStyle.Spacing.small + 2)
      .background(
        isSupport ? BankStyle.Colors.canvas : BankStyle.Colors.accent,
        in: .rect(cornerRadius: BankStyle.CornerRadius.bubble)
      )
      .frame(maxWidth: .infinity, alignment: isSupport ? .leading : .trailing)
      .containerRelativeFrame(.horizontal, alignment: isSupport ? .leading : .trailing) { width, _ in
        width * BankStyle.Size.bubbleWidthRatio
      }
      if isSupport { Spacer(minLength: 0) }
    }
  }
  @ViewBuilder private var footer: some View {
    let time = Text(message.date, format: .dateTime.hour().minute())
      .font(BankStyle.Typography.caption)
      .foregroundStyle(isSupport ? Color.secondary : BankStyle.Colors.secondaryOnDark)
    if let action = message.action {
      Divider().padding(.horizontal, -BankStyle.Spacing.medium)
      HStack {
        Button(action) { onAction(action) }.font(BankStyle.Typography.body.weight(.medium))
          .foregroundStyle(BankStyle.Colors.accent)
        Spacer()
        time
      }
    } else {
      time.frame(maxWidth: .infinity, alignment: .trailing)
    }
  }
  private var markdown: AttributedString {
    (try? AttributedString(
      markdown: message.text,
      options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)))
      ?? AttributedString(message.text)
  }
}

/// Аватар ассистента: жёлтый круг с буквой демо-бренда.
struct BankAssistantAvatar: View {
  var size = BankStyle.Size.chatHeaderAvatar
  var body: some View {
    Text("Б").font(.system(size: size * 0.5, weight: .heavy, design: .rounded))
      .foregroundStyle(.black.opacity(0.85))
      .frame(width: size, height: size)
      .background(BankStyle.Colors.brand, in: .circle)
      .accessibilityHidden(true)
  }
}

#Preview {
  VStack(spacing: 12) {
    BankChatBubble(
      message: BankChatMessage(
        author: .support, text: "**Новый сервис**\n\nПолис можно оформить в приложении.",
        action: "Оформить полис"))
    BankChatBubble(message: BankChatMessage(author: .user, text: "Спасибо!"))
  }.padding()
}
