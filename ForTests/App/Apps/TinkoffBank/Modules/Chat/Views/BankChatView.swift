import SwiftUI

/// Вкладка «Чат»: переписка с поддержкой.
struct BankChatView: View {
  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var model = ChatViewModel()
  @State private var scrolledMessageID: UUID?

  // MARK: - Body

  var body: some View {
    ScrollView {
      LazyVStack(spacing: BankStyle.Spacing.medium) {
        ForEach(model.days) { day in
          dateSeparator(day.date)
          ForEach(day.messages) { message in
            BankChatBubbleView(message: message, dateTitle: model.title(for: message.date)) {
              model.sendAction($0)
            }
              .transition(.move(edge: .bottom).combined(with: .opacity))
              .id(message.id)
          }
        }
        if model.isAwaitingReply {
          typingIndicator
        }
      }
      .scrollTargetLayout()
      .padding(BankStyle.Spacing.page)
      .animation(reduceMotion ? nil : BankStyle.Motion.expand, value: model.messages)
    }
    .defaultScrollAnchor(.bottom)
    .scrollPosition(id: $scrolledMessageID, anchor: .bottom)
    .scrollDismissesKeyboard(.interactively)
    .background(BankStyle.Colors.page)
    .safeAreaInset(edge: .top, spacing: .zero) {
      BankChatHeaderView {
        bank.alertMessage = String(localized: "Демо: звонок в поддержку недоступен")
      } onVideoCall: {
        bank.alertMessage = String(localized: "Демо: видеозвонок недоступен")
      }
    }
    .safeAreaInset(edge: .bottom, spacing: .zero) {
      BankMessageComposerView(text: $model.draft, canSend: model.canSend) {
        model.sendDraft()
      }
    }
    .toolbar(.hidden, for: .navigationBar)
    .onAppear { bank.markMessagesAsRead() }
    .onChange(of: model.messages.count) {
      withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
        scrolledMessageID = model.messages.last?.id
      }
    }
  }

  // MARK: - UI Components

  private var typingIndicator: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      BankAssistantAvatarView(size: BankStyle.Size.chatAvatar)
      Image(systemName: "ellipsis")
        .symbolEffect(.variableColor.iterative)
        .padding(BankStyle.Spacing.medium)
        .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.bubble))
        .accessibilityLabel("Ассистент печатает")
      Spacer(minLength: .zero)
    }
  }

  // MARK: - Private Methods

  private func dateSeparator(_ date: Date) -> some View {
    Text(model.title(for: date))
      .font(BankStyle.Typography.caption.weight(.medium))
      .foregroundStyle(.secondary)
      .padding(.vertical, BankStyle.Spacing.tiny)
  }
}

#Preview("Светлая") {
  NavigationStack { BankChatView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankChatView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
