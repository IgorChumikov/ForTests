import SwiftUI

/// Сообщение чата: у поддержки серый пузырь с подписью и кнопкой-ссылкой, у пользователя синий.
struct BankChatBubbleView: View {
  // MARK: - Public Properties

  let message: BankChatMessage
  var authorTitle = String(localized: "Ассистент поддержки")
  /// Подпись дня в шапке сообщения поддержки, например «Сегодня». Без неё — дата.
  var dateTitle: String?
  var onAction: (String) -> Void = { _ in }

  // MARK: - Private Properties

  private var isSupport: Bool { message.author == .support }
  private var alignment: Alignment { isSupport ? .leading : .trailing }

  private var markdown: AttributedString {
    let options = AttributedString.MarkdownParsingOptions(
      interpretedSyntax: .inlineOnlyPreservingWhitespace
    )
    // Некорректная разметка не ошибка: показываем исходный текст как есть.
    return (try? AttributedString(markdown: message.text, options: options))
      ?? AttributedString(message.text)
  }

  // MARK: - Body

  var body: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.small) {
      if isSupport {
        BankAssistantAvatarView(size: BankStyle.Size.chatAvatar)
      } else {
        Spacer(minLength: .zero)
      }
      bubble
      if isSupport {
        Spacer(minLength: .zero)
      }
    }
  }

  // MARK: - UI Components

  private var bubble: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.compact) {
      if isSupport {
        header
      }
      Text(markdown)
        .font(BankStyle.Typography.body)
        .foregroundStyle(isSupport ? Color.primary : .white)
        .tint(isSupport ? BankStyle.Colors.accent : .white)
      footer
    }
    .padding(.horizontal, BankStyle.Spacing.medium)
    .padding(.vertical, BankStyle.Spacing.regular)
    .background(
      isSupport ? BankStyle.Colors.canvas : BankStyle.Colors.accent,
      in: .rect(cornerRadius: BankStyle.CornerRadius.bubble)
    )
    .frame(maxWidth: .infinity, alignment: alignment)
    .containerRelativeFrame(.horizontal, alignment: alignment) { width, _ in
      width * BankStyle.Size.bubbleWidthRatio
    }
  }

  private var header: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      Text(authorTitle.bankTranslated)
        .foregroundStyle(BankStyle.Colors.accent)
      Group {
        if let dateTitle {
          Text(dateTitle)
        } else {
          Text(message.date, format: .dateTime.day().month(.wide))
        }
      }
      .foregroundStyle(.secondary)
    }
    .font(BankStyle.Typography.caption)
    .lineLimit(1)
  }

  private var time: some View {
    Text(message.date, format: .dateTime.hour().minute())
      .font(BankStyle.Typography.caption)
      .foregroundStyle(isSupport ? Color.secondary : BankStyle.Colors.secondaryOnDark)
  }

  @ViewBuilder
  private var footer: some View {
    if let action = message.action {
      Divider()
        .padding(.horizontal, -BankStyle.Spacing.medium)
      HStack(spacing: BankStyle.Spacing.small) {
        Button(action) { onAction(action) }
          .font(BankStyle.Typography.body.weight(.medium))
          .foregroundStyle(BankStyle.Colors.accent)
        Spacer(minLength: .zero)
        time
      }
    } else {
      time.frame(maxWidth: .infinity, alignment: .trailing)
    }
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.medium) {
    BankChatBubbleView(
      message: BankChatMessage(
        author: .support,
        text: "**Новый сервис**\n\nПолис можно оформить в приложении.",
        action: "Оформить полис"
      )
    )
    BankChatBubbleView(message: BankChatMessage(author: .user, text: "Спасибо!"))
  }
  .padding()
}
