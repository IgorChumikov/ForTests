import SwiftUI

/// Поле ввода сообщения: многострочное, с кнопкой отправки или микрофона.
struct BankMessageComposer: View {
  @Binding var text: String
  let canSend: Bool
  let onSend: () -> Void
  @FocusState private var isFocused: Bool
  var body: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.small) {
      HStack(alignment: .bottom) {
        TextField("Сообщение", text: $text, axis: .vertical)
          .lineLimit(1...5).focused($isFocused)
          .padding(.vertical, BankStyle.Spacing.small + 2)
        if canSend {
          Button("Отправить", systemImage: "arrow.up.circle.fill", action: onSend)
            .labelStyle(.iconOnly).font(.title2).foregroundStyle(BankStyle.Colors.accent)
            .padding(.bottom, BankStyle.Spacing.tiny)
            .transition(.scale.combined(with: .opacity))
        } else {
          Image(systemName: "mic").font(.title3).foregroundStyle(.secondary)
            .padding(.bottom, BankStyle.Spacing.small).accessibilityHidden(true)
        }
      }
      .font(BankStyle.Typography.body)
      .padding(.horizontal, BankStyle.Spacing.medium)
      .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
      .animation(BankStyle.Motion.fade, value: canSend)
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.vertical, BankStyle.Spacing.small)
    .background(.bar)
  }
}

#Preview {
  VStack {
    Spacer()
    BankMessageComposer(text: .constant(""), canSend: false) {}
    BankMessageComposer(text: .constant("Привет"), canSend: true) {}
  }
}
