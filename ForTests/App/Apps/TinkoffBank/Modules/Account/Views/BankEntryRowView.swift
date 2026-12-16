import SwiftUI

/// Строка операции в истории: направление, название, дата и сумма.
struct BankEntryRowView: View {
  // MARK: - Public Properties

  let entry: BankEntry

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Image(systemName: entry.isIncome ? "arrow.down.left.circle.fill" : "arrow.up.right.circle.fill")
        .font(.title)
        .foregroundStyle(.teal)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: .zero) {
        Text(entry.title)
          .font(BankStyle.Typography.cardTitle)
        Text(entry.date, style: .date)
          .font(BankStyle.Typography.caption)
          .foregroundStyle(.secondary)
      }
      Spacer(minLength: BankStyle.Spacing.small)
      Text(entry.amount.rubles)
        .foregroundStyle(entry.isIncome ? Color.green : .primary)
    }
    .padding(.vertical, BankStyle.Spacing.compact)
    .contentShape(.rect)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.small) {
    ForEach(BankEntry.samples(relativeTo: .now)) { BankEntryRowView(entry: $0) }
  }
  .padding()
}
