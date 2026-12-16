import SwiftUI

struct BankProfile<Destination: View>: View {
  let name: String
  @Binding var query: String
  @ViewBuilder var destination: () -> Destination
  private typealias Space = BankStyle.Spacing
  var body: some View {
    VStack(spacing: Space.small) {
      HStack(spacing: Space.small) {
        Image(systemName: "person.crop.circle.fill").font(.title).foregroundStyle(
          BankStyle.Colors.accent)
        VStack(alignment: .leading, spacing: 0) {
          HStack(spacing: Space.tiny) {
            Text(name).font(.headline)
            Image(systemName: "chevron.right").font(BankStyle.Typography.small)
          }
          Text("PRO").font(BankStyle.Typography.micro).padding(.horizontal, Space.compact)
            .foregroundStyle(.black).background(BankStyle.Colors.pro, in: .capsule)
        }
        Spacer()
        Text("БАНК · ДЕМО").font(BankStyle.Typography.small.bold()).padding(
          .horizontal, Space.medium
        )
        .padding(.vertical, Space.tiny).foregroundStyle(.black).background(
          BankStyle.Colors.brand, in: .capsule)
        NavigationLink(destination: destination) {
          Image(systemName: "gift.fill").foregroundStyle(.white).frame(
            width: Space.avatar, height: Space.avatar
          ).background(BankStyle.Colors.gift, in: .circle)
        }.accessibilityLabel("Бонусы")
      }
      HStack(spacing: Space.compact) {
        Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
        TextField("Поиск", text: $query).textFieldStyle(.plain)
        if !query.isEmpty {
          Button("Очистить", systemImage: "xmark.circle.fill") { query = "" }.labelStyle(.iconOnly)
        }
      }.font(.subheadline).padding(.horizontal, Space.small).frame(minHeight: Space.avatar)
        .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
    }.padding(.top, BankStyle.Spacing.headerTop)
  }
}
#Preview {
  VStack {
    BankProfile(name: "Игорь", query: .constant("")) { Text("Бонусы") }
    BankProfile(name: "Игорь", query: .constant("Счёт")) { Text("Бонусы") }
  }.padding()
}
