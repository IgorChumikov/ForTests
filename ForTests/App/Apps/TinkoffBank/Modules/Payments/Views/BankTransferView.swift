import SwiftUI

/// Перевод по телефону: выбор получателя и ввод суммы.
struct BankTransferView: View {
  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss
  @FocusState private var isQueryFocused: Bool
  @State private var model: BankTransferViewModel

  // MARK: - Initialization

  /// - Parameter recipient: Получатель, выбранный заранее, или `nil` для поиска.
  init(recipient: String? = nil) {
    _model = State(initialValue: BankTransferViewModel(recipient: recipient))
  }

  // MARK: - Body

  var body: some View {
    NavigationStack {
      List {
        if let recipient = model.recipient {
          amountForm(recipient: recipient)
        } else {
          recipientSearch
        }
      }
      .listStyle(.plain)
      .navigationTitle("Кому перевести")
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button("Закрыть") { dismiss() }
        }
      }
      .onAppear { isQueryFocused = true }
    }
  }

  // MARK: - UI Components

  @ViewBuilder
  private var recipientSearch: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Text("+7")
      TextField("Номер или имя", text: $model.query)
        .focused($isQueryFocused)
    }
    if model.canUseQueryAsPhone {
      Button(model.query) { model.recipient = model.query }
    }
    ForEach(model.filteredContacts) { contact in
      Button {
        model.recipient = contact.name
      } label: {
        contactRow(contact)
      }
    }
  }

  // MARK: - Private Methods

  @ViewBuilder
  private func amountForm(recipient: String) -> some View {
    Text(recipient)
      .font(BankStyle.Typography.cardTitle)
    Text(bank.selectedAccount.name + " · " + bank.selectedAccount.balance.rubles)
    TextField("Сумма", value: $model.amount, format: .number)
      .keyboardType(.numberPad)
    Button("Перевести \(model.amount.rubles)") {
      bank.transfer(amount: model.amount, to: recipient)
    }
    Button("Сменить получателя") { model.recipient = nil }
  }

  private func contactRow(_ contact: BankContact) -> some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Image(systemName: "person.circle.fill")
        .font(.largeTitle)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: .zero) {
        Text(contact.name)
        Text("+7 " + contact.phone)
          .foregroundStyle(.secondary)
          .font(BankStyle.Typography.caption)
      }
    }
  }
}

#Preview("Поиск") {
  BankTransferView()
    .environment(BankViewModel())
}

#Preview("Получатель выбран") {
  BankTransferView(recipient: "Анна")
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
