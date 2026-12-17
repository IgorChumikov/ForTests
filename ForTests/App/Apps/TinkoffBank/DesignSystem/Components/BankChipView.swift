import SwiftUI

/// Широкая белая плашка-ярлык с иконкой слева, например «На оплату» и «Регулярные».
struct BankChipView: View {
  // MARK: - Constants

  private enum Constants {
    static let minimumScaleFactor: CGFloat = 0.85
  }

  // MARK: - Public Properties

  let title: String
  let icon: String

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.regular) {
      Image(systemName: icon)
        .font(BankStyle.Typography.cardTitle)
        .foregroundStyle(BankStyle.Colors.accent)
        .accessibilityHidden(true)
      Text(title.bankTranslated)
        .font(BankStyle.Typography.body.weight(.medium))
        .foregroundStyle(.primary)
        .lineLimit(1)
        .minimumScaleFactor(Constants.minimumScaleFactor)
      Spacer(minLength: .zero)
    }
    .padding(.horizontal, BankStyle.Spacing.inset)
    .frame(maxWidth: .infinity, minHeight: BankStyle.Size.chip)
    .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.chip))
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.chip))
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.regular) {
    BankChipView(title: "На оплату", icon: "doc.text.fill")
    BankChipView(title: "Регулярные", icon: "arrow.triangle.2.circlepath")
  }
  .padding()
  .background(BankStyle.Colors.canvas)
}
