import SwiftUI

/// Поле ввода сообщения: многострочное, с кнопкой отправки или значком микрофона.
struct BankMessageComposerView: View {
  // MARK: - Constants

  private enum Constants {
    static let lineLimit = 1...5
  }

  // MARK: - Public Properties

  @Binding var text: String
  let canSend: Bool
  let onSend: () -> Void

  // MARK: - Body

  var body: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.small) {
      TextField("Сообщение", text: $text, axis: .vertical)
        .lineLimit(Constants.lineLimit)
        .padding(.vertical, BankStyle.Spacing.regular)
      trailingControl
    }
    .font(BankStyle.Typography.body)
    .padding(.horizontal, BankStyle.Spacing.medium)
    .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
    .animation(BankStyle.Motion.fade, value: canSend)
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.vertical, BankStyle.Spacing.small)
    .background(.bar)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var trailingControl: some View {
    if canSend {
      Button("Отправить", systemImage: "arrow.up.circle.fill", action: onSend)
        .labelStyle(.iconOnly)
        .font(.title2)
        .foregroundStyle(BankStyle.Colors.accent)
        .padding(.bottom, BankStyle.Spacing.tiny)
        .transition(.scale.combined(with: .opacity))
    } else {
      Image(systemName: "mic")
        .font(.title3)
        .foregroundStyle(.secondary)
        .padding(.bottom, BankStyle.Spacing.small)
        .accessibilityHidden(true)
    }
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.small) {
    Spacer(minLength: .zero)
    BankMessageComposerView(text: .constant(""), canSend: false) {}
    BankMessageComposerView(text: .constant("Привет"), canSend: true) {}
  }
}
