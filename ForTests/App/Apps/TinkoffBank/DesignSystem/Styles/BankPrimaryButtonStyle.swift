import SwiftUI

/// Главная кнопка экрана: жёлтая #FFDD2D с тёмным текстом.
struct BankPrimaryButtonStyle: ButtonStyle {
  // MARK: - Constants

  private enum Constants {
    static let foregroundOpacity = 0.85
    static let pressedOpacity = 0.7
    static let regularHorizontalPadding = BankStyle.Spacing.page * 1.5
  }

  // MARK: - Public Properties

  var isCompact = false

  // MARK: - Private Properties

  private var backgroundShape: AnyShape {
    isCompact ? AnyShape(.capsule) : AnyShape(.rect(cornerRadius: BankStyle.CornerRadius.tile))
  }

  // MARK: - Public Methods

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .font(isCompact ? BankStyle.Typography.body.weight(.semibold) : BankStyle.Typography.cardTitle)
      .foregroundStyle(.black.opacity(Constants.foregroundOpacity))
      .padding(
        .horizontal,
        isCompact ? BankStyle.Spacing.page : Constants.regularHorizontalPadding
      )
      .frame(
        maxWidth: isCompact ? nil : .infinity,
        minHeight: isCompact ? BankStyle.Size.compactButton : BankStyle.Size.button
      )
      .background(BankStyle.Colors.brand, in: backgroundShape)
      .opacity(configuration.isPressed ? Constants.pressedOpacity : 1)
      .animation(BankStyle.Motion.fade, value: configuration.isPressed)
  }
}

extension ButtonStyle where Self == BankPrimaryButtonStyle {
  static var bankPrimary: BankPrimaryButtonStyle { BankPrimaryButtonStyle() }
  static var bankPrimaryCompact: BankPrimaryButtonStyle { BankPrimaryButtonStyle(isCompact: true) }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    Button("Продолжить") {}.buttonStyle(.bankPrimary)
    Button("Выбрать подарок") {}.buttonStyle(.bankPrimaryCompact)
  }
  .padding()
}
