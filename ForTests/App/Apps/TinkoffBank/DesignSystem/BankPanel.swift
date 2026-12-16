import SwiftUI

struct BankPanel<Content: View>: View {
  var fill = BankStyle.Colors.surface
  @ViewBuilder var content: () -> Content
  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.medium, content: content)
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(BankStyle.Spacing.inset)
      .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.panel))
      .shadow(
        color: BankStyle.Shadows.color, radius: BankStyle.Shadows.radius,
        y: BankStyle.Shadows.offset)
  }
}
#Preview {
  VStack {
    BankPanel { Text("Счёт") }
    BankPanel(fill: .mint.opacity(0.2)) { Text("Бонусы") }
  }.padding()
}
