import SwiftUI

/// Вкладка «Чат»: переписка с поддержкой.
struct BankChat: View {
  @Environment(BankViewModel.self) private var bank
  @State private var model = ChatViewModel()
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var position: UUID?
  var body: some View {
    ScrollView {
      LazyVStack(spacing: BankStyle.Spacing.medium) {
        ForEach(model.days, id: \.date) { day in
          Text(day.date, format: .dateTime.day().month(.wide))
            .font(BankStyle.Typography.caption.weight(.medium)).foregroundStyle(.secondary)
            .padding(.vertical, BankStyle.Spacing.tiny)
          ForEach(day.messages) { message in
            BankChatBubble(message: message) { action in model.handle(action: action) }
              .transition(.move(edge: .bottom).combined(with: .opacity))
              .id(message.id)
          }
        }
        if model.isTyping {
          HStack(spacing: BankStyle.Spacing.small) {
            BankAssistantAvatar(size: BankStyle.Size.chatAvatar)
            Image(systemName: "ellipsis").symbolEffect(.variableColor.iterative)
              .padding(BankStyle.Spacing.medium)
              .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.bubble))
              .accessibilityLabel("Ассистент печатает")
            Spacer()
          }
        }
      }
      .scrollTargetLayout()
      .padding(BankStyle.Spacing.page)
      .animation(reduceMotion ? nil : BankStyle.Motion.expand, value: model.messages)
    }
    .defaultScrollAnchor(.bottom)
    .scrollPosition(id: $position, anchor: .bottom)
    .onChange(of: model.messages.count) {
      withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
        position = model.messages.last?.id
      }
    }
    .scrollDismissesKeyboard(.interactively)
    .background(BankStyle.Colors.page)
    .safeAreaInset(edge: .top, spacing: 0) {
      BankChatHeader {
        bank.notice = "Демо: звонок в поддержку недоступен"
      } onVideo: {
        bank.notice = "Демо: видеозвонок недоступен"
      }
    }
    .safeAreaInset(edge: .bottom, spacing: 0) {
      BankMessageComposer(text: $model.draft, canSend: model.canSend) { model.send() }
    }
    .toolbar(.hidden, for: .navigationBar)
    .onAppear { bank.unread = 0 }
  }
}

#Preview("Светлая") { NavigationStack { BankChat() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankChat() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
