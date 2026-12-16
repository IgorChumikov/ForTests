import SwiftUI

/// Главная кнопка экрана: жёлтая `#FFDD2D` с тёмным текстом.
struct BankPrimaryButtonStyle: ButtonStyle {
  var isCompact = false
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .font(isCompact ? BankStyle.Typography.body.weight(.semibold) : BankStyle.Typography.cardTitle)
      .foregroundStyle(.black.opacity(0.85))
      .padding(.horizontal, isCompact ? BankStyle.Spacing.page : BankStyle.Spacing.page * 1.5)
      .frame(maxWidth: isCompact ? nil : .infinity, minHeight: isCompact ? BankStyle.Size.compactButton : BankStyle.Size.button)
      .background(
        BankStyle.Colors.brand,
        in: isCompact
          ? AnyShape(.capsule) : AnyShape(.rect(cornerRadius: BankStyle.CornerRadius.tile)))
      .opacity(configuration.isPressed ? 0.7 : 1)
      .animation(BankStyle.Motion.fade, value: configuration.isPressed)
  }
}

extension ButtonStyle where Self == BankPrimaryButtonStyle {
  static var bankPrimary: BankPrimaryButtonStyle { BankPrimaryButtonStyle() }
  static var bankPrimaryCompact: BankPrimaryButtonStyle { BankPrimaryButtonStyle(isCompact: true) }
}

#Preview {
  VStack {
    Button("Продолжить") {}.buttonStyle(.bankPrimary)
    Button("Выбрать подарок") {}.buttonStyle(.bankPrimaryCompact)
  }.padding()
}
