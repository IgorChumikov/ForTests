import SwiftUI

/// Аватар контакта с именем под ним и меткой клиента банка.
struct BankContactAvatar: View {
  let contact: BankContact
  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.contact
  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      avatar
        .frame(width: size, height: size)
        .overlay(alignment: .bottomTrailing) {
          if contact.isClient {
            Circle().fill(BankStyle.Colors.brand)
              .frame(width: BankStyle.Size.contactBadge, height: BankStyle.Size.contactBadge)
              .overlay(Circle().stroke(BankStyle.Colors.surface, lineWidth: 2))
              .accessibilityHidden(true)
          }
        }
      Text(contact.name).font(BankStyle.Typography.caption).foregroundStyle(.primary)
        .multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
    }
    .frame(width: size + BankStyle.Spacing.medium)
    .accessibilityElement(children: .combine)
  }
  @ViewBuilder private var avatar: some View {
    if let symbol = contact.symbol {
      Image(systemName: symbol).font(.title2).foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(contact.color.gradient, in: .circle)
    } else {
      Text(contact.initial).font(.title2.weight(.medium)).foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(contact.color.opacity(0.55), in: .circle)
    }
  }
}

#Preview {
  HStack(alignment: .top) {
    BankContactAvatar(contact: BankContact(name: "Себе", symbol: "person.fill", color: .orange))
    BankContactAvatar(contact: BankContact(name: "Дмитрий Иванов"))
    BankContactAvatar(contact: BankContact(name: "Анна", isClient: false))
  }.padding()
}
