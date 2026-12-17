import SwiftUI

/// Перевод по телефону: выбор получателя и ввод суммы.
struct BankTransferView: View {
  // MARK: - Constants

  private enum Constants {
    static let countryFlag = "🇷🇺"
    static let countryCode = "+7"
    static let scanIcon = "text.viewfinder"
    static let phoneIcon = "phone.fill"
  }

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
      Group {
        if let recipient = model.recipient {
          amountForm(recipient: recipient)
        } else {
          recipientSearch
        }
      }
      .background(BankStyle.Colors.page)
      .navigationTitle(model.recipient == nil ? String(localized: "Кому перевести") : String(localized: "Перевод"))
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button("Закрыть") { dismiss() }
        }
      }
    }
  }

  // MARK: - UI Components

  private var recipientSearch: some View {
    VStack(spacing: .zero) {
      searchBar
        .padding(.horizontal, BankStyle.Spacing.page)
        .padding(.bottom, BankStyle.Spacing.small)
      ScrollView {
        LazyVStack(spacing: .zero) {
          if let phone = model.queryPhone {
            Button {
              model.recipient = phone
            } label: {
              BankContactRowView(
                title: phone,
                subtitle: String(localized: "Перевести по номеру"),
                symbol: Constants.phoneIcon,
                color: BankStyle.Colors.accent
              )
            }
          }
          ForEach(model.filteredContacts) { contact in
            Button {
              model.recipient = contact.name
            } label: {
              BankContactRowView(contact: contact)
            }
          }
          if model.filteredContacts.isEmpty && model.queryPhone == nil {
            ContentUnavailableView.search(text: model.query)
          }
        }
        .buttonStyle(.plain)
        .padding(.horizontal, BankStyle.Spacing.page)
      }
      .scrollDismissesKeyboard(.interactively)
    }
    .onAppear { isQueryFocused = true }
  }

  private var searchBar: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Button {
        bank.alertMessage = String(localized: "Демо: переводы доступны только на российские номера")
      } label: {
        HStack(spacing: BankStyle.Spacing.small) {
          Text(Constants.countryFlag)
          Text(Constants.countryCode)
            .foregroundStyle(.primary)
        }
        .font(.body)
        .padding(.horizontal, BankStyle.Spacing.page)
        .frame(minHeight: BankStyle.Size.button)
        .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
      }
      .buttonStyle(.plain)
      .accessibilityLabel("Код страны \(Constants.countryCode)")
      HStack(spacing: BankStyle.Spacing.small) {
        TextField("Номер или имя", text: $model.query)
          .font(.body)
          .focused($isQueryFocused)
          .autocorrectionDisabled()
          .submitLabel(.search)
        Button("Сканировать номер", systemImage: Constants.scanIcon) {
          bank.alertMessage = String(localized: "Демо: сканирование номера недоступно")
        }
        .labelStyle(.iconOnly)
        .font(.title3)
        .foregroundStyle(BankStyle.Colors.accent)
      }
      .padding(.horizontal, BankStyle.Spacing.page)
      .frame(minHeight: BankStyle.Size.button)
      .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
    }
  }

  // MARK: - Private Methods

  private func amountForm(recipient: String) -> some View {
    ScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
        recipientHeader(recipient)
        BankPanelView(fill: BankStyle.Colors.canvas) {
          Text("Сумма")
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
          TextField("Сумма", value: $model.amount, format: .number)
            .font(.largeTitle.bold())
            .keyboardType(.numberPad)
          Text("\(bank.selectedAccount.name) · \(bank.selectedAccount.balance.rubles)")
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
        }
        Button("Перевести \(model.amount.rubles)") {
          bank.transfer(amount: model.amount, to: recipient)
        }
        .buttonStyle(.bankPrimary)
      }
      .padding(BankStyle.Spacing.page)
    }
  }

  private func recipientHeader(_ recipient: String) -> some View {
    let contact = model.contacts.first { $0.name == recipient }
    return HStack(spacing: BankStyle.Spacing.small) {
      Group {
        if let contact {
          BankContactRowView(contact: contact)
        } else {
          BankContactRowView(
            title: recipient,
            subtitle: String(localized: "Перевод по номеру телефона"),
            symbol: Constants.phoneIcon,
            color: BankStyle.Colors.accent
          )
        }
      }
      Button("Сменить") { model.recipient = nil }
        .font(BankStyle.Typography.body)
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
