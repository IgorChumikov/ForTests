import SwiftUI

/// Градиентный баннер с крупной полупрозрачной иконкой и заголовком внизу.
struct BankBannerView: View {
  // MARK: - Constants

  private enum Constants {
    static let iconHeightRatio: CGFloat = 0.68
    static let iconOpacity = 0.38
    static let iconRotation = Angle.degrees(-12)
    static let gradientEndOpacity = 0.84
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  let color: Color
  var height: CGFloat = 150
  let action: () -> Void

  // MARK: - Body

  var body: some View {
    Button(action: action) {
      ZStack(alignment: .bottomLeading) {
        background
        Text(title.bankTranslated)
          .font(BankStyle.Typography.cardTitle)
          .multilineTextAlignment(.leading)
          .foregroundStyle(.white)
          .padding(BankStyle.Spacing.inset)
      }
      .frame(minHeight: height)
      .clipShape(.rect(cornerRadius: BankStyle.CornerRadius.panel))
    }
    .buttonStyle(.plain)
  }

  // MARK: - UI Components

  private var background: some View {
    LinearGradient(
      colors: [color, .black.opacity(Constants.gradientEndOpacity)],
      startPoint: .topTrailing,
      endPoint: .bottomLeading
    )
    .overlay(alignment: .topTrailing) {
      Image(systemName: icon)
        .resizable()
        .scaledToFit()
        .frame(height: height * Constants.iconHeightRatio)
        .foregroundStyle(.white.opacity(Constants.iconOpacity))
        .rotationEffect(Constants.iconRotation)
        .padding(BankStyle.Spacing.small)
        .accessibilityHidden(true)
    }
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankBannerView(title: "На море", icon: "water.waves", color: .cyan) {}
    BankBannerView(title: "Мой дом", icon: "sofa.fill", color: .orange, height: 100) {}
  }
  .padding()
}
