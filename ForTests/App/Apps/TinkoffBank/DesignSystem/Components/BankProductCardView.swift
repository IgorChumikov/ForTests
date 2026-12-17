import SwiftUI

/// Карточка товара: изображение с плашкой баллов или скидки, цена, старая цена и название.
struct BankProductCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let tallAspectRatio: CGFloat = 0.82
    static let squareAspectRatio: CGFloat = 1
    static let imageFillOpacity = 0.14
    static let imagePaddingRatio: CGFloat = 0.2
    static let nameLineLimit = 2
    static let minimumScaleFactor: CGFloat = 0.8
    static let badgeVerticalPadding: CGFloat = 3
  }

  // MARK: - Public Properties

  let product: BankProduct
  var width = BankStyle.Size.productLarge

  // MARK: - Private Properties

  private var aspectRatio: CGFloat {
    width > BankStyle.Size.productSmall ? Constants.tallAspectRatio : Constants.squareAspectRatio
  }

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      image
        .padding(.bottom, BankStyle.Spacing.tiny)
      price
      Text(product.name.bankTranslated)
        .font(BankStyle.Typography.label)
        .lineLimit(Constants.nameLineLimit)
        .multilineTextAlignment(.leading)
      Text(product.seller.bankTranslated)
        .font(BankStyle.Typography.caption)
        .foregroundStyle(.secondary)
        .lineLimit(1)
    }
    .frame(width: width, alignment: .leading)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }

  // MARK: - UI Components

  private var image: some View {
    RoundedRectangle(cornerRadius: BankStyle.CornerRadius.tile)
      .fill(product.tint.opacity(Constants.imageFillOpacity))
      .aspectRatio(aspectRatio, contentMode: .fit)
      .overlay {
        Image(systemName: product.symbol)
          .resizable()
          .scaledToFit()
          .symbolRenderingMode(.hierarchical)
          .foregroundStyle(product.tint)
          .padding(width * Constants.imagePaddingRatio)
          .accessibilityHidden(true)
      }
      .overlay(alignment: .bottomLeading) {
        badge.padding(BankStyle.Spacing.small)
      }
  }

  @ViewBuilder
  private var badge: some View {
    if let points = product.points {
      BankCashbackBadgeView(points: points)
    } else if let discount = product.discount {
      Text("−\(discount)%")
        .font(BankStyle.Typography.caption.bold())
        .foregroundStyle(BankStyle.Colors.cashbackText)
        .padding(.horizontal, BankStyle.Spacing.compact)
        .padding(.vertical, Constants.badgeVerticalPadding)
        .background(BankStyle.Colors.cashback, in: .capsule)
    }
  }

  private var price: some View {
    HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.tiny) {
      Text(product.price.rubles)
        .font(BankStyle.Typography.body.bold())
      if let oldPrice = product.oldPrice {
        Text(oldPrice.rubles)
          .font(BankStyle.Typography.caption)
          .strikethrough()
          .foregroundStyle(.secondary)
      }
    }
    .lineLimit(1)
    .minimumScaleFactor(Constants.minimumScaleFactor)
  }
}

#Preview {
  HStack(alignment: .top, spacing: BankStyle.Spacing.medium) {
    BankProductCardView(product: CityViewModel.sampleShoppingProducts[0])
    BankProductCardView(
      product: CityViewModel.sampleGroceries[1],
      width: BankStyle.Size.productSmall
    )
  }
  .padding()
}
