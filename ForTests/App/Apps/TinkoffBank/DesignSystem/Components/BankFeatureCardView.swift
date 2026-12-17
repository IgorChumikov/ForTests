import SwiftUI

/// Карточка продукта: заголовок и подзаголовок сверху, иллюстрация в правом нижнем углу,
/// необязательная плашка кэшбэка внизу слева.
struct BankFeatureCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let illustrationRatio: CGFloat = 0.42
    static let subtitleTrailingRatio: CGFloat = 0.35
    static let subtitleOpacity = 0.6
  }

  // MARK: - Public Properties

  let title: String
  var subtitle: String?
  let symbol: String
  var symbolColors: (primary: Color, secondary: Color) = (
    BankStyle.Colors.brand, BankStyle.Colors.illustrationGray
  )
  var fill = AnyShapeStyle(BankStyle.Colors.canvas)
  var foreground = Color.primary
  var cashback: Int?
  var height = BankStyle.Size.featureRegular
  var showsPedestal = true

  // MARK: - Body

  var body: some View {
    ZStack(alignment: .topLeading) {
      Rectangle().fill(fill)
      illustration
      texts
    }
    .frame(maxWidth: .infinity, minHeight: height, maxHeight: height)
    .clipShape(.rect(cornerRadius: BankStyle.CornerRadius.large))
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.large))
    .accessibilityElement(children: .combine)
  }

  // MARK: - UI Components

  private var illustration: some View {
    BankIllustrationView(
      symbol: symbol,
      primary: symbolColors.primary,
      secondary: symbolColors.secondary,
      size: min(height, BankStyle.Size.featureRegular) * Constants.illustrationRatio,
      showsPedestal: showsPedestal
    )
    .padding(BankStyle.Spacing.medium)
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
  }

  private var texts: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      Text(title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
        .foregroundStyle(foreground)
      if let subtitle {
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.label)
          .foregroundStyle(foreground.opacity(Constants.subtitleOpacity))
          .fixedSize(horizontal: false, vertical: true)
      }
      Spacer(minLength: .zero)
      if let cashback {
        BankCashbackBadgeView(upTo: cashback)
      }
    }
    .multilineTextAlignment(.leading)
    .padding(BankStyle.Spacing.inset)
    .padding(.trailing, subtitle == nil ? .zero : height * Constants.subtitleTrailingRatio)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.medium) {
    BankFeatureCardView(
      title: "Копить",
      subtitle: "Вклады, накопительные счета и инвестиционные продукты",
      symbol: "lock.square.stack.fill"
    )
    HStack(spacing: BankStyle.Spacing.medium) {
      BankFeatureCardView(
        title: "Топливо",
        symbol: "fuelpump.fill",
        cashback: 17,
        height: BankStyle.Size.featureCompact
      )
      BankFeatureCardView(
        title: "Работа",
        symbol: "briefcase.fill",
        fill: AnyShapeStyle(BankStyle.Colors.brand),
        height: BankStyle.Size.featureCompact
      )
    }
  }
  .padding()
}
