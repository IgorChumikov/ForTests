import SwiftUI

/// Строка операции в истории: иконка категории, название, категория, сумма, баллы и счёт.
struct BankEntryRowView: View {
  // MARK: - Public Properties

  let entry: BankEntry
  /// Название счёта списания.
  let accountName: String
  /// Название счёта зачисления для перевода между своими счетами.
  var targetAccountName: String?

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.medium) {
      icon
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
          Text(entry.title.bankTranslated)
            .font(.body)
            .lineLimit(1)
          Spacer(minLength: .zero)
          Text(entry.formattedAmount)
            .font(.body.monospacedDigit())
            .foregroundStyle(entry.isIncome ? BankStyle.Colors.positive : .primary)
            .fixedSize()
        }
        HStack(spacing: BankStyle.Spacing.small) {
          Text(entry.category.bankTranslated)
            .lineLimit(1)
          Spacer(minLength: .zero)
          details
            .layoutPriority(1)
        }
        .font(BankStyle.Typography.body)
        .foregroundStyle(.secondary)
      }
    }
    .padding(.vertical, BankStyle.Spacing.small)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }

  // MARK: - UI Components

  private var icon: some View {
    Image(systemName: entry.icon)
      .font(.title3.weight(.semibold))
      .foregroundStyle(entry.tint == nil ? BankStyle.Colors.accent : .white)
      .frame(width: BankStyle.Size.thumbnail, height: BankStyle.Size.thumbnail)
      .background(entry.tint ?? BankStyle.Colors.inset, in: .circle)
      .accessibilityHidden(true)
  }

  private var details: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      if entry.bonus > 0 {
        Text("+\(entry.bonus)")
          .font(BankStyle.Typography.label.bold())
          .foregroundStyle(.white)
          .padding(.horizontal, BankStyle.Spacing.compact)
          .background(Color(.systemGray3), in: .capsule)
      }
      Text(accountName.bankTranslated)
      if let targetAccountName {
        Image(systemName: "arrow.right.circle.fill")
          .accessibilityLabel("на счёт")
        Text(targetAccountName.bankTranslated)
      }
    }
    .lineLimit(1)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.small) {
    ForEach(BankEntry.samples(relativeTo: BankDemoDate.start)) { entry in
      BankEntryRowView(
        entry: entry,
        accountName: "Дебетовая карта",
        targetAccountName: entry.isInternalTransfer ? "Получка" : nil
      )
    }
  }
  .padding()
}
