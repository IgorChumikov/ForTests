import SwiftUI

/// Круглый знак магазина доставки с процентом кэшбэка и временем доставки.
struct BankStoreBadgeView: View {
  // MARK: - Constants

  private enum Constants {
    static let letterSizeRatio: CGFloat = 0.46
    static let innerCircleRatio: CGFloat = 0.7
    static let badgeVerticalPadding: CGFloat = 2
  }

  // MARK: - Public Properties

  let store: BankStore

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.store

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      mark
      Text(store.delivery.bankTranslated)
        .font(BankStyle.Typography.caption)
        .lineLimit(1)
    }
    .padding(.top, BankStyle.Spacing.tiny)
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("\(store.name), кэшбэк \(store.cashback)%, доставка \(store.delivery)")
  }

  // MARK: - UI Components

  private var mark: some View {
    Text(store.name.prefix(1))
      .font(.system(size: size * Constants.letterSizeRatio, weight: .black, design: .rounded))
      .foregroundStyle(store.color)
      .frame(width: size * Constants.innerCircleRatio, height: size * Constants.innerCircleRatio)
      .background(.white, in: .circle)
      .frame(width: size, height: size)
      .background(store.color, in: .circle)
      .overlay(alignment: .topTrailing) { cashbackBadge }
  }

  private var cashbackBadge: some View {
    Text("\(store.cashback)%")
      .font(BankStyle.Typography.caption.bold())
      .foregroundStyle(BankStyle.Colors.cashbackText)
      .padding(.horizontal, BankStyle.Spacing.compact)
      .padding(.vertical, Constants.badgeVerticalPadding)
      .background(BankStyle.Colors.cashback, in: .capsule)
      .offset(x: BankStyle.Spacing.tiny, y: -BankStyle.Spacing.tiny)
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.medium) {
    ForEach(CityViewModel.sampleStores) { BankStoreBadgeView(store: $0) }
  }
  .padding()
}
