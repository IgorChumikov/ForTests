import SwiftUI

/// Цветная карточка раздела «Ещё»: жёлтая фирменная или оранжево-цветной градиент.
struct BankShowcaseMoreCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let subtitleOpacity = 0.75
  }

  // MARK: - Public Properties

  let service: BankService

  // MARK: - Private Properties

  private var isBrand: Bool { service.tint == BankStyle.Colors.brand }

  private var gradientColors: [Color] {
    isBrand ? [service.tint] : [BankStyle.Colors.decorOrange, service.tint]
  }

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      Text(service.title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
      if let subtitle = service.subtitle {
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.label)
          .opacity(Constants.subtitleOpacity)
      }
      Spacer(minLength: .zero)
    }
    .foregroundStyle(isBrand ? Color.black : .white)
    .padding(BankStyle.Spacing.medium)
    .frame(
      width: BankStyle.Size.productLarge,
      height: BankStyle.Size.featureCompact,
      alignment: .topLeading
    )
    .background(
      LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing),
      in: .rect(cornerRadius: BankStyle.CornerRadius.large)
    )
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    ForEach(ShowcaseViewModel.sampleMoreServices) { BankShowcaseMoreCardView(service: $0) }
  }
  .padding()
}
