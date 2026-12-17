import SwiftUI

/// Тёмный промо-баннер «Витрины» с подарочной иллюстрацией и жёлтой кнопкой.
struct BankShowcaseHeroView: View {
  // MARK: - Constants

  private enum Constants {
    static var title: String { String(localized: "Когда хочется порадовать близких") }
    static let illustrationSize = BankStyle.Size.featureCompact
    static let giftSecondary = Color(white: 0.75)
    static let heartOffset = CGSize(width: illustrationSize * 0.25, height: illustrationSize * 0.42)
    static let cardOffset = CGSize(width: -illustrationSize * 0.5, height: -illustrationSize * 0.1)
    static let cardRotation = Angle.degrees(-24)
  }

  // MARK: - Public Properties

  let service: BankService
  let onSearch: () -> Void
  let onSelect: () -> Void

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.medium) {
      HStack(spacing: .zero) {
        Spacer(minLength: .zero)
        searchButton
      }
      illustration
      Text(Constants.title)
        .font(.title2.bold())
        .foregroundStyle(.white)
        .multilineTextAlignment(.center)
      if let subtitle = service.subtitle {
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.body)
          .foregroundStyle(BankStyle.Colors.secondaryOnDark)
          .multilineTextAlignment(.center)
      }
      Button("Выбрать подарок", action: onSelect)
        .buttonStyle(.bankPrimaryCompact)
    }
    .padding(.horizontal, BankStyle.Spacing.page * 2)
    .padding(.bottom, BankStyle.Spacing.page + BankStyle.CornerRadius.sheet)
    .frame(maxWidth: .infinity)
    .background(
      LinearGradient(colors: BankStyle.Colors.showcaseHero, startPoint: .bottom, endPoint: .top)
    )
  }

  // MARK: - UI Components

  private var searchButton: some View {
    Button("Поиск", systemImage: "magnifyingglass", action: onSearch)
      .labelStyle(.iconOnly)
      .font(.title3)
      .foregroundStyle(.white)
      .frame(minWidth: BankStyle.Size.navigationBar, minHeight: BankStyle.Size.navigationBar)
  }

  private var illustration: some View {
    ZStack {
      BankIllustrationView(
        symbol: "gift.fill",
        primary: BankStyle.Colors.brand,
        secondary: Constants.giftSecondary,
        size: Constants.illustrationSize,
        showsPedestal: false
      )
      Image(systemName: "heart.fill")
        .font(.largeTitle)
        .foregroundStyle(BankStyle.Colors.brand)
        .offset(Constants.heartOffset)
      Image(systemName: "creditcard.fill")
        .font(.largeTitle)
        .foregroundStyle(.red)
        .rotationEffect(Constants.cardRotation)
        .offset(Constants.cardOffset)
    }
    .accessibilityHidden(true)
  }
}

#Preview {
  BankShowcaseHeroView(service: ShowcaseViewModel().gift) {} onSelect: {}
}
