import SwiftUI

/// Иконка в скруглённом квадрате с подписью снизу: сервисы «Витрины» и категории «Города».
struct BankIconLabel: View {
  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  var fill = BankStyle.Colors.canvas
  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.iconTile
  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      Image(systemName: icon).font(.title2).symbolRenderingMode(.hierarchical)
        .foregroundStyle(tint)
        .frame(width: size, height: size)
        .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.chip))
        .accessibilityHidden(true)
      Text(title).font(BankStyle.Typography.caption).foregroundStyle(.primary)
        .multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
        .minimumScaleFactor(0.85)
    }
    .frame(minWidth: size)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  HStack(alignment: .top) {
    BankIconLabel(title: "Безопасность", icon: "shield.fill")
    BankIconLabel(
      title: "Путешествия", icon: "airplane", tint: .orange, fill: .orange.opacity(0.15))
  }.padding()
}
