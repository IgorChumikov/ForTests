import SwiftUI

struct BankAccountRow: View {
  let name: String
  let balance: String
  let icon: String
  let cards: [String]
  var badge: String?
  var body: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.medium) {
      Image(systemName: icon).font(.largeTitle).symbolRenderingMode(.palette).foregroundStyle(
        .white, BankStyle.Colors.accent
      ).accessibilityHidden(true)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.compact) {
        HStack {
          Text(balance).font(BankStyle.Typography.amount)
          Spacer(minLength: 4)
          if let badge {
            Label(badge, systemImage: "crown.fill").font(BankStyle.Typography.small.bold())
              .foregroundStyle(.white).padding(.horizontal, BankStyle.Spacing.compact).padding(
                .vertical, BankStyle.Spacing.tiny
              ).background(BankStyle.Colors.reward, in: .capsule)
          }
        }
        Text(name).font(BankStyle.Typography.detail)
        if !cards.isEmpty {
          BankCarousel(spacing: BankStyle.Spacing.compact) {
            ForEach(cards, id: \.self) { digits in
              BankCard(digits: digits).frame(
                width: BankStyle.Spacing.thumbnail)
            }
          }
        }
      }.frame(maxWidth: .infinity, alignment: .leading)
    }
  }
}
#Preview {
  VStack {
    BankAccountRow(
      name: "Дебетовая", balance: "500 ₽", icon: "creditcard", cards: ["4567"], badge: "10 ₽")
    BankAccountRow(name: "Вклад", balance: "0 ₽", icon: "house", cards: [])
  }.padding()
}
