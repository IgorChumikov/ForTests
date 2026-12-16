import SwiftUI

struct BankTile: View {
  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  let action: () -> Void
  var body: some View {
    Button(action: action) {
      VStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: icon).font(BankStyle.Typography.action).foregroundStyle(tint)
          .frame(maxWidth: .infinity, minHeight: BankStyle.Spacing.button).background(
            BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
        Text(title).font(BankStyle.Typography.small).multilineTextAlignment(.center).lineLimit(
          2, reservesSpace: true
        )
        .minimumScaleFactor(0.8)
      }
    }.buttonStyle(.plain)
  }
}
#Preview {
  HStack {
    BankTile(title: "Внести", icon: "plus") {}
    BankTile(title: "Перевести другу", icon: "person", tint: .orange) {}
  }.padding()
}
