import SwiftUI

/// Иконка в скруглённом квадрате с подписью снизу: сервисы «Витрины» и разделы «Города».
struct BankIconLabelView: View {
  // MARK: - Constants

  private enum Constants {
    static let titleLineLimit = 2
    static let minimumScaleFactor: CGFloat = 0.85
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  var fill = BankStyle.Colors.canvas

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.iconTile

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      Image(systemName: icon)
        .font(.title2)
        .symbolRenderingMode(.hierarchical)
        .foregroundStyle(tint)
        .frame(width: size, height: size)
        .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.chip))
        .accessibilityHidden(true)
      Text(title.bankTranslated)
        .font(BankStyle.Typography.caption)
        .foregroundStyle(.primary)
        .multilineTextAlignment(.center)
        .lineLimit(Constants.titleLineLimit, reservesSpace: true)
        .minimumScaleFactor(Constants.minimumScaleFactor)
    }
    .frame(minWidth: size)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  HStack(alignment: .top, spacing: BankStyle.Spacing.small) {
    BankIconLabelView(title: "Безопасность", icon: "shield.fill")
    BankIconLabelView(
      title: "Путешествия",
      icon: "airplane",
      tint: .orange,
      fill: .orange.opacity(0.15)
    )
  }
  .padding()
}
