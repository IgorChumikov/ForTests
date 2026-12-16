import SwiftUI

/// Пополнение выбранного счёта со своего счёта или из другого банка.
struct BankDepositView: View {
  // MARK: - Constants

  private enum Constants {
    static let defaultAmount = 100
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var sourceAccountID: Int?
  @State private var amount = Constants.defaultAmount
  @State private var isSourceListExpanded = false

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      Text("Пополнить · \(bank.selectedAccount.name)")
        .font(.title2.bold())
      sourcePicker
      Button(isSourceListExpanded ? "Скрыть счета" : "Все счета") {
        isSourceListExpanded.toggle()
        sourceAccountID = nil
      }
      TextField("Сумма", value: $amount, format: .number)
        .keyboardType(.numberPad)
        .textFieldStyle(.roundedBorder)
      Button("Пополнить на \(amount.rubles)") {
        bank.deposit(amount: amount, fromAccountID: sourceAccountID)
      }
      .buttonStyle(.borderedProminent)
      HStack(spacing: BankStyle.Spacing.small) {
        Button("По QR-коду") { bank.presentedSheet = .scan }
        ShareLink(item: String(localized: "Демо-сбор · \(amount.rubles)")) { Text("Создать сбор") }
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }

  // MARK: - UI Components

  private var sourcePicker: some View {
    Picker("Откуда", selection: $sourceAccountID) {
      Text("Другой банк").tag(Int?.none)
      ForEach(bank.depositSources(isExpanded: isSourceListExpanded)) { account in
        Text(account.name + " · " + account.balance.rubles).tag(Optional(account.id))
      }
    }
    .pickerStyle(.menu)
  }
}

#Preview("Светлая") {
  NavigationStack { BankDepositView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankDepositView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
