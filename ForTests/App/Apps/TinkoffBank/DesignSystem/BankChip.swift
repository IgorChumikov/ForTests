import SwiftUI

/// Широкая белая кнопка-ярлык с иконкой слева, например «На оплату» и «Регулярные».
struct BankChip: View {
  let title: String
  let icon: String
  var body: some View {
    HStack(spacing: BankStyle.Spacing.small + 2) {
      Image(systemName: icon).font(BankStyle.Typography.cardTitle)
        .foregroundStyle(BankStyle.Colors.accent).accessibilityHidden(true)
      Text(title).font(BankStyle.Typography.body.weight(.medium)).foregroundStyle(.primary)
        .lineLimit(1).minimumScaleFactor(0.85)
      Spacer(minLength: 0)
    }
    .padding(.horizontal, BankStyle.Spacing.inset)
    .frame(maxWidth: .infinity, minHeight: BankStyle.Size.chip)
    .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.chip))
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.chip))
  }
}

#Preview {
  HStack {
    BankChip(title: "На оплату", icon: "doc.text.fill")
    BankChip(title: "Регулярные", icon: "arrow.triangle.2.circlepath")
  }.padding().background(BankStyle.Colors.canvas)
}
