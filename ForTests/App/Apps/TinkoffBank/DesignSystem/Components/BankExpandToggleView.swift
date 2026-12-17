import SwiftUI

/// Капсула «Скрытые счета» / «Скрыть», раскрывающая список.
///
/// Глаз перечёркивается анимацией символа, текст плавно перетекает в новый,
/// а капсула меняет ширину на пружине. При «Уменьшении движения» анимации нет.
struct BankExpandToggleView: View {
  // MARK: - Public Properties

  @Binding var isExpanded: Bool
  var fill = BankStyle.Colors.inset

  // MARK: - Private Properties

  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  // MARK: - Body

  var body: some View {
    Button {
      withAnimation(reduceMotion ? nil : BankStyle.Motion.toggle) {
        isExpanded.toggle()
      }
    } label: {
      HStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: isExpanded ? "eye.slash.fill" : "eye.fill")
          .contentTransition(.symbolEffect(.replace))
        Text(isExpanded ? "Скрыть" : "Скрытые счета")
          .contentTransition(.interpolate)
      }
      .font(BankStyle.Typography.body.weight(.medium))
      .foregroundStyle(.primary)
      .padding(.horizontal, BankStyle.Spacing.page)
      .frame(minHeight: BankStyle.Size.compactButton)
      .background(fill, in: .capsule)
      // Пока капсула сужается, уходящий текст не выглядывает за её край.
      .clipShape(.capsule)
      .contentShape(.capsule)
    }
    .buttonStyle(BankPressableButtonStyle())
    .sensoryFeedback(.selection, trigger: isExpanded)
  }
}

/// Лёгкое сжатие при нажатии, как у системных кнопок.
private struct BankPressableButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .scaleEffect(configuration.isPressed ? 0.96 : 1)
      .opacity(configuration.isPressed ? 0.85 : 1)
      .animation(BankStyle.Motion.fade, value: configuration.isPressed)
  }
}

// MARK: - Transitions

extension AnyTransition {
  /// Появление строки раскрывающегося списка: проявляется и чуть опускается.
  static var bankListReveal: AnyTransition {
    .asymmetric(
      insertion: .opacity.combined(with: .scale(scale: 0.97, anchor: .top)),
      removal: .opacity
    )
  }
}

#Preview {
  @Previewable @State var isExpanded = false
  BankExpandToggleView(isExpanded: $isExpanded)
    .padding()
}
