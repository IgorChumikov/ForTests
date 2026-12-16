import SwiftUI

struct BankAccountRow: View {
  let name: String
  let balance: String
  let icon: String
  let cards: [String]
  var badge: String?
  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      Image(systemName: icon).font(.title).foregroundStyle(.teal).accessibilityHidden(true)
      VStack(alignment: .leading, spacing: 8) {
        HStack {
          Text(balance).font(BankStyle.Typography.amount)
          Spacer(minLength: 4)
          if let badge {
            Text(badge).font(.caption.bold()).padding(5).background(
              .mint.opacity(0.18), in: .capsule)
          }
        }
        Text(name).font(.subheadline)
        if !cards.isEmpty {
          BankCarousel {
            ForEach(cards, id: \.self) { digits in
              BankCard(digits: digits, color: digits == cards.first ? .teal : .indigo).frame(
                width: 52)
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
