import SwiftUI

/// Демо-экран оплаты телефоном или сканирования QR-кода.
struct BankTerminalView: View {
  enum Mode {
    case scan
    case pay
  }

  // MARK: - Constants

  private enum Constants {
    static let spacing: CGFloat = 24
    static let symbolMaxWidth: CGFloat = 200
  }

  // MARK: - Public Properties

  var mode = Mode.pay

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss
  @State private var isBalanceHidden = true
  @State private var isFlashlightOn = false
  @State private var isReadCompleted = false

  private var symbol: String {
    mode == .scan ? BankStyle.Icons.scan : "wave.3.right.circle.fill"
  }

  private var statusTitle: String {
    switch (mode, isReadCompleted) {
    case (.scan, true): String(localized: "Тестовый QR · 150 ₽")
    case (.scan, false): String(localized: "Сканирование QR-кода")
    case (.pay, true): String(localized: "Терминал обнаружен")
    case (.pay, false): String(localized: "Поднесите телефон к терминалу")
    }
  }

  // MARK: - Body

  var body: some View {
    VStack(spacing: Constants.spacing) {
      toolbar
      Spacer(minLength: .zero)
      Image(systemName: symbol)
        .resizable()
        .scaledToFit()
        .frame(maxWidth: Constants.symbolMaxWidth)
        .foregroundStyle(isFlashlightOn ? .yellow : .mint)
        .symbolEffect(.bounce, value: isReadCompleted)
        .accessibilityHidden(true)
      Text(statusTitle)
        .font(.title2.bold())
        .multilineTextAlignment(.center)
      Button(isReadCompleted ? "Повторить" : "Симулировать считывание") {
        isReadCompleted.toggle()
      }
      .buttonStyle(.bordered)
      Spacer(minLength: .zero)
      controls
    }
    .padding(Constants.spacing)
    .frame(maxWidth: .infinity)
    .background(.black)
    .foregroundStyle(.white)
    .tint(.mint)
  }

  // MARK: - UI Components

  private var toolbar: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Button("Закрыть", systemImage: "xmark.circle.fill") { dismiss() }
        .labelStyle(.iconOnly)
      Spacer(minLength: .zero)
      Text("Демо")
        .font(BankStyle.Typography.caption)
    }
  }

  @ViewBuilder
  private var controls: some View {
    switch mode {
    case .scan:
      Toggle("Подсветка", isOn: $isFlashlightOn)
    case .pay:
      @Bindable var bank = bank
      Picker("Счёт", selection: $bank.selectedAccountID) {
        ForEach(bank.accounts) { Text($0.name).tag($0.id) }
      }
      Button(isBalanceHidden ? String(localized: "Показать баланс") : bank.selectedAccount.balance.rubles) {
        isBalanceHidden.toggle()
      }
    }
  }
}

#Preview("Оплата") {
  BankTerminalView()
    .environment(BankViewModel())
}

#Preview("Сканирование") {
  BankTerminalView(mode: .scan)
    .environment(BankViewModel())
}
