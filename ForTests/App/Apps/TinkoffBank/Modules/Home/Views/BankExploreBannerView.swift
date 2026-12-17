import SwiftUI

/// Крупный баннер подборки: градиент, иллюстрация, заголовок по центру и кнопка-капсула.
struct BankExploreBannerView: View {
  // MARK: - Constants

  private enum Constants {
    static let height: CGFloat = 300
    static let symbolSize: CGFloat = 96
    static let symbolOpacity = 0.85
    static let actionFillOpacity = 0.3
  }

  // MARK: - Public Properties

  let banner: ExploreViewModel.Banner

  // MARK: - Private Properties

  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    Button {
      isDetailPresented = true
    } label: {
      VStack(spacing: BankStyle.Spacing.small) {
        Text(banner.title.bankTranslated)
          .font(.title2.bold())
        Text(banner.subtitle.bankTranslated)
          .font(.body)
          .foregroundStyle(BankStyle.Colors.secondaryOnDark)
        Text(banner.action.bankTranslated)
          .font(BankStyle.Typography.body.weight(.semibold))
          .padding(.horizontal, BankStyle.Spacing.page)
          .padding(.vertical, BankStyle.Spacing.small)
          .background(.white.opacity(Constants.actionFillOpacity), in: .capsule)
          .padding(.top, BankStyle.Spacing.tiny)
        Spacer(minLength: .zero)
        illustration
      }
      .multilineTextAlignment(.center)
      .foregroundStyle(.white)
      .padding(BankStyle.Spacing.page)
      .frame(maxWidth: .infinity, minHeight: Constants.height)
      .background(
        LinearGradient(colors: banner.colors, startPoint: .top, endPoint: .bottom),
        in: .rect(cornerRadius: BankStyle.CornerRadius.sheet)
      )
      .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
    }
    .buttonStyle(.plain)
    .bankFavoriteSheet(
      title: banner.title,
      icon: banner.symbols.first ?? "gift.fill",
      color: banner.colors.last ?? BankStyle.Colors.accent,
      isPresented: $isDetailPresented
    )
  }

  // MARK: - UI Components

  private var illustration: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.headerTop) {
      ForEach(banner.symbols, id: \.self) { symbol in
        Image(systemName: symbol)
          .resizable()
          .scaledToFit()
          .frame(width: Constants.symbolSize, height: Constants.symbolSize)
          .foregroundStyle(.white.opacity(Constants.symbolOpacity))
          .shadow(color: .black.opacity(0.25), radius: 8, y: 6)
      }
    }
    .accessibilityHidden(true)
  }
}
