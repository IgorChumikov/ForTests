import SwiftUI

/// Второй шаг пополнения: откуда, куда и сумма.
struct BankDepositAmountView: View {
  // MARK: - Constants

  private enum Constants {
    static let defaultAmount = 100
    static let otherBankIcon = "building.columns.fill"
  }

  // MARK: - Public Properties

  let source: BankDepositSource

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var amount = Constants.defaultAmount
  @FocusState private var isAmountFocused: Bool

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
        sourceRow
        BankPanelView(fill: BankStyle.Colors.canvas) {
          Text("Сумма")
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
          TextField("Сумма", value: $amount, format: .number)
            .font(.largeTitle.bold())
            .keyboardType(.numberPad)
            .focused($isAmountFocused)
          Text("На счёт «\(bank.selectedAccount.name.bankTranslated)»")
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
        }
        Button("Пополнить на \(amount.rubles)") {
          bank.deposit(amount: amount, fromAccountID: source.accountID)
        }
        .buttonStyle(.bankPrimary)
      }
      .padding(BankStyle.Spacing.page)
    }
    .navigationTitle("Пополнение")
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
    .onAppear { isAmountFocused = true }
  }

  // MARK: - UI Components

  @ViewBuilder
  private var sourceRow: some View {
    if let id = source.accountID, let account = bank.account(withID: id) {
      BankDepositAccountRowView(account: account)
    } else {
      BankContactRowView(
        title: String(localized: "Из другого банка"),
        subtitle: String(localized: "Перевод через СБП"),
        symbol: Constants.otherBankIcon,
        color: BankStyle.Colors.accent
      )
    }
  }
}

#Preview {
  NavigationStack { BankDepositAmountView(source: .otherBank) }
    .environment(BankViewModel())
}
