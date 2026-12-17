import SwiftUI

/// Две карточки сводки: траты за месяц и вход в «Кэшбэк и бонусы».
struct BankSummaryView: View {
  // MARK: - Public Properties

  /// Счёт для сводки или `nil` для всех счетов.
  var accountID: Int?

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  private var monthTitle: String {
    String(localized: "Трат в \(bank.today.prepositionalMonthName())")
  }

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.medium) {
      NavigationLink {
        BankHistoryView(accountID: accountID)
      } label: {
        expensesPanel
      }
      NavigationLink {
        BankRewardsView()
      } label: {
        rewardsPanel
      }
    }
    .buttonStyle(.plain)
  }

  // MARK: - UI Components

  private var expensesPanel: some View {
    let expenses = bank.monthlyExpenses(accountID: accountID)
    return BankPanelView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(accountID == nil ? "Все операции" : "По счёту")
          .font(BankStyle.Typography.title)
        Text(monthTitle.bankTranslated)
          .font(BankStyle.Typography.detail)
        Text(expenses.reduce(0, +).rubles)
          .font(BankStyle.Typography.detail)
        Spacer(minLength: BankStyle.Spacing.small)
        BankMeterView(values: expenses.map(Double.init), colors: BankStyle.Colors.chart)
      }
      .frame(minHeight: BankStyle.Size.summary)
    }
  }

  private var rewardsPanel: some View {
    BankPanelView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
        Text("Кэшбэк и бонусы")
          .font(BankStyle.Typography.title)
          .multilineTextAlignment(.leading)
        Spacer(minLength: BankStyle.Spacing.small)
        BankPartnerMarksView()
      }
      .frame(minHeight: BankStyle.Size.summary)
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankSummaryView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankSummaryView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
