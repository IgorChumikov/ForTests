import SwiftUI

/// Объёмная иллюстрация из SF Symbol: символ стоит на светлом подиуме с мягкой тенью.
///
/// Заменяет фирменные 3D-рендеры, которые нельзя переносить в проект.
struct BankIllustrationView: View {
  // MARK: - Constants

  private enum Constants {
    static let pedestalOverlapRatio: CGFloat = 0.12
    static let pedestalWidthRatio: CGFloat = 1.35
    static let pedestalHeightRatio: CGFloat = 0.36
    static let pedestalColors = [Color.white, Color(white: 0.88)]
    static let symbolShadowOpacity = 0.18
    static let symbolShadowRadiusRatio: CGFloat = 0.08
    static let symbolShadowOffsetRatio: CGFloat = 0.06
    static let pedestalShadowOpacity = 0.08
    static let pedestalShadowRadiusRatio: CGFloat = 0.06
    static let pedestalShadowOffsetRatio: CGFloat = 0.04
  }

  // MARK: - Public Properties

  let symbol: String
  var primary = BankStyle.Colors.brand
  var secondary = BankStyle.Colors.illustrationGray
  var size: CGFloat = 64
  var showsPedestal = true

  // MARK: - Body

  var body: some View {
    VStack(spacing: -size * Constants.pedestalOverlapRatio) {
      Image(systemName: symbol)
        .resizable()
        .scaledToFit()
        .symbolRenderingMode(.palette)
        .foregroundStyle(primary, secondary)
        .frame(width: size, height: size)
        .shadow(
          color: .black.opacity(Constants.symbolShadowOpacity),
          radius: size * Constants.symbolShadowRadiusRatio,
          y: size * Constants.symbolShadowOffsetRatio
        )
        .zIndex(1)
      if showsPedestal {
        pedestal
      }
    }
    .accessibilityHidden(true)
  }

  // MARK: - UI Components

  private var pedestal: some View {
    Ellipse()
      .fill(LinearGradient(colors: Constants.pedestalColors, startPoint: .top, endPoint: .bottom))
      .frame(
        width: size * Constants.pedestalWidthRatio,
        height: size * Constants.pedestalHeightRatio
      )
      .shadow(
        color: .black.opacity(Constants.pedestalShadowOpacity),
        radius: size * Constants.pedestalShadowRadiusRatio,
        y: size * Constants.pedestalShadowOffsetRatio
      )
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.page) {
    BankIllustrationView(symbol: "lock.shield.fill")
    BankIllustrationView(symbol: "creditcard.fill", primary: .black, size: 48)
    BankIllustrationView(symbol: "gift.fill", showsPedestal: false)
  }
  .padding()
  .background(BankStyle.Colors.canvas)
}
