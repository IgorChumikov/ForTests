import SwiftUI

/// Круглый знак магазина доставки с процентом кэшбэка и временем доставки.
struct BankStoreBadge: View {
  let store: BankStore
  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.store
  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      Text(store.name.prefix(1))
        .font(.system(size: size * 0.46, weight: .black, design: .rounded))
        .foregroundStyle(store.color)
        .frame(width: size * 0.7, height: size * 0.7)
        .background(.white, in: .circle)
        .frame(width: size, height: size)
        .background(store.color, in: .circle)
        .overlay(alignment: .topTrailing) {
          Text("\(store.cashback)%").font(BankStyle.Typography.caption.bold())
            .foregroundStyle(BankStyle.Colors.cashbackText)
            .padding(.horizontal, BankStyle.Spacing.compact)
            .padding(.vertical, BankStyle.Spacing.tiny - 2)
            .background(BankStyle.Colors.cashback, in: .capsule)
            .offset(x: BankStyle.Spacing.tiny, y: -BankStyle.Spacing.tiny)
        }
      Text(store.delivery).font(BankStyle.Typography.caption).lineLimit(1)
    }
    .padding(.top, BankStyle.Spacing.tiny)
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("\(store.name), кэшбэк \(store.cashback)%, доставка \(store.delivery)")
  }
}

#Preview {
  HStack {
    ForEach(CityViewModel().stores) { BankStoreBadge(store: $0) }
  }.padding()
}
