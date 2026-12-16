import SwiftUI

/// Карточка товара: изображение с плашкой баллов или скидки, цена, старая цена, название.
struct BankProductCard: View {
  let product: BankProduct
  var width = BankStyle.Size.productLarge
  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      RoundedRectangle(cornerRadius: BankStyle.CornerRadius.tile)
        .fill(product.tint.opacity(0.14))
        .aspectRatio(width > BankStyle.Size.productSmall ? 0.82 : 1, contentMode: .fit)
        .overlay {
          Image(systemName: product.symbol).resizable().scaledToFit()
            .symbolRenderingMode(.hierarchical).foregroundStyle(product.tint)
            .padding(width * 0.2).accessibilityHidden(true)
        }
        .overlay(alignment: .bottomLeading) {
          Group {
            if let points = product.points {
              BankCashbackBadge(points: points)
            } else if let discount = product.discount {
              Text("−\(discount)%").font(BankStyle.Typography.caption.bold())
                .foregroundStyle(BankStyle.Colors.cashbackText)
                .padding(.horizontal, BankStyle.Spacing.compact)
                .padding(.vertical, BankStyle.Spacing.tiny - 1)
                .background(BankStyle.Colors.cashback, in: .capsule)
            }
          }.padding(BankStyle.Spacing.small)
        }
        .padding(.bottom, BankStyle.Spacing.tiny)
      HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.tiny) {
        Text(product.price.rubles).font(BankStyle.Typography.body.bold())
        if let oldPrice = product.oldPrice {
          Text(oldPrice.rubles).font(BankStyle.Typography.caption).strikethrough()
            .foregroundStyle(.secondary)
        }
      }.lineLimit(1).minimumScaleFactor(0.8)
      Text(product.name).font(BankStyle.Typography.label).lineLimit(2)
        .multilineTextAlignment(.leading)
      Text(product.seller).font(BankStyle.Typography.caption).foregroundStyle(.secondary)
        .lineLimit(1)
    }
    .frame(width: width, alignment: .leading)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  HStack(alignment: .top) {
    BankProductCard(
      product: BankProduct(
        name: "Ёлка искусственная 180 см", seller: "Зимний двор", price: 6982, oldPrice: 23000,
        points: 69, symbol: "tree.fill", tint: .green))
    BankProductCard(
      product: BankProduct(
        name: "Яйцо куриное С0, 10 шт", seller: "Гастроном", price: 120, oldPrice: 139,
        symbol: "oval.portrait.fill", tint: .brown),
      width: BankStyle.Size.productSmall)
  }.padding()
}
