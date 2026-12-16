import SwiftUI

struct BankTile: View {
  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  let action: () -> Void
  var body: some View {
    Button(action: action) {
      VStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: icon).font(.title3.bold()).foregroundStyle(tint)
          .frame(maxWidth: .infinity, minHeight: 48).background(
            tint.opacity(0.11), in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
        Text(title).font(.caption).multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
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
