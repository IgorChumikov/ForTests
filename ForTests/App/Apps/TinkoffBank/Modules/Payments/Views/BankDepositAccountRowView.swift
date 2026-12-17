import SwiftUI

/// Счёт в списке «Откуда пополнить»: иконка в синем круге, остаток и название.
struct BankDepositAccountRowView: View {
  // MARK: - Public Properties

  let account: BankAccount

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.page) {
      Image(systemName: account.icon)
        .font(.title2)
        .foregroundStyle(.white)
        .frame(width: BankStyle.Size.thumbnail, height: BankStyle.Size.thumbnail)
        .background(BankStyle.Colors.accent, in: .circle)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(account.balanceText)
          .font(BankStyle.Typography.heading)
          .foregroundStyle(.primary)
        if let dollarText = account.dollarText {
          Text(dollarText.bankTranslated)
            .font(BankStyle.Typography.body.monospacedDigit())
            .foregroundStyle(.secondary)
        }
        Text(account.name.bankTranslated)
          .font(.body)
          .foregroundStyle(.primary)
      }
      Spacer(minLength: .zero)
    }
    .padding(.vertical, BankStyle.Spacing.small)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  VStack(spacing: .zero) {
    ForEach(BankAccount.samples.prefix(3)) { BankDepositAccountRowView(account: $0) }
  }
  .padding()
}
