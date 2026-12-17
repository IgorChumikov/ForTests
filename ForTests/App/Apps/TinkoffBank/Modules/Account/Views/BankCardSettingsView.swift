import SwiftUI

/// Серый блок «Настройки» на экране карты: ПИН-код, оповещения и способы оплаты.
struct BankCardSettingsView: View {
  // MARK: - Constants

  private enum Constants {
    static let rowHeight: CGFloat = 56
    static let helpSize: CGFloat = 28
  }

  // MARK: - Public Properties

  let digits: String

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Text("Настройки")
        .font(BankStyle.Typography.heading)
        .accessibilityAddTraits(.isHeader)
        .padding(.bottom, BankStyle.Spacing.small)
      linkRow("Изменить ПИН-код") {
        bank.alertMessage = String(localized: "Демо: смена ПИН-кода недоступна")
      }
      toggleRow("ПИН-код при оплате картой", keyPath: \.isPinRequired)
      linkRow("Оповещения об операциях", subtitle: String(localized: "Подключены")) {
        bank.alertMessage = String(localized: "Оповещения приходят push-уведомлениями")
      }
      toggleRow("Покупки в интернете", keyPath: \.isOnlinePaymentEnabled)
      toggleRow("Снятие наличных", keyPath: \.isCashWithdrawalEnabled)
      toggleRow("Оплата по лицу", keyPath: \.isFacePayEnabled) {
        Button {
          bank.alertMessage = String(localized: "Оплата по лицу работает в магазинах-партнёрах с биометрическими терминалами")
        } label: {
          Image(systemName: "questionmark")
            .font(BankStyle.Typography.label.bold())
            .foregroundStyle(.secondary)
            .frame(width: Constants.helpSize, height: Constants.helpSize)
            .background(BankStyle.Colors.inset, in: .circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Что такое оплата по лицу")
      }
    }
    .padding(BankStyle.Spacing.page)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
  }

  // MARK: - Private Methods

  private func linkRow(
    _ title: LocalizedStringKey,
    subtitle: String? = nil,
    action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      HStack(spacing: BankStyle.Spacing.small) {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
          Text(title)
            .font(.body)
          if let subtitle {
            Text(subtitle)
              .font(BankStyle.Typography.label)
              .foregroundStyle(.secondary)
          }
        }
        Spacer(minLength: .zero)
        Image(systemName: "chevron.right")
          .font(BankStyle.Typography.body.weight(.semibold))
          .foregroundStyle(.tertiary)
      }
      .frame(minHeight: Constants.rowHeight)
      .contentShape(.rect)
    }
    .buttonStyle(.plain)
  }

  private func toggleRow(
    _ title: LocalizedStringKey,
    keyPath: WritableKeyPath<BankCardSettings, Bool>,
    @ViewBuilder accessory: () -> some View = { EmptyView() }
  ) -> some View {
    HStack(spacing: BankStyle.Spacing.medium) {
      Text(title)
        .font(.body)
      Spacer(minLength: .zero)
      accessory()
      Toggle(title, isOn: binding(keyPath))
        .labelsHidden()
    }
    .frame(minHeight: Constants.rowHeight)
  }

  private func binding(_ keyPath: WritableKeyPath<BankCardSettings, Bool>) -> Binding<Bool> {
    Binding {
      bank.settings(forCard: digits)[keyPath: keyPath]
    } set: { value in
      bank.updateSettings(forCard: digits) { $0[keyPath: keyPath] = value }
    }
  }
}

#Preview {
  BankCardSettingsView(digits: "1906")
    .padding()
    .environment(BankViewModel())
}
