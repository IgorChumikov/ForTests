import SwiftUI

/// Лист «Настройки»: данные пользователя, безопасность, оформление и сведения о приложении.
struct BankSettingsView: View {
  // MARK: - Constants

  private enum Constants {
    /// Вымышленные телефон и адрес; почта на зарезервированном домене example.com.
    static let phone = "+7 977 214-63-08"
    static let email = "chumikov.igor@example.com"
    static let address = "123456, г. Москва, ул. Примерная, д. 1"
    static let iconSize: CGFloat = 42
    static let rowHeight: CGFloat = 60
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss

  private var versionText: String {
    let info = Bundle.main.infoDictionary
    let version = info?["CFBundleShortVersionString"] as? String ?? "1.0"
    let build = info?["CFBundleVersion"] as? String ?? "1"
    return String(localized: "Версия \(version) (\(build))")
  }

  // MARK: - Body

  var body: some View {
    @Bindable var bank = bank
    NavigationStack {
      ScrollView {
        VStack(spacing: BankStyle.Spacing.page) {
          section("Ваши данные", accessory: "Все") {
            row("Телефон", subtitle: Constants.phone, icon: "phone.fill")
            row("Почта", subtitle: Constants.email, icon: "envelope.fill")
            row("Адреса", subtitle: Constants.address, icon: "house.fill")
          }
          section("Безопасность", accessory: "Все функции") {
            row("Доступы к данным", icon: "lock.open.fill")
            row("Устройства", icon: "iphone")
            row("Вход в приложение", icon: "arrow.right.to.line")
            row("Скрытие баланса", icon: "eye.slash.fill")
          }
          section("Приложение") {
            themeRow
            row("Платежи и переводы", icon: "wallet.bifold.fill")
            languageRow
          }
          section("Дополнительно") {
            row("Связь с банком", icon: "bubble.left.and.bubble.right.fill")
            row("О приложении", icon: "info")
          }
          Text(versionText.bankTranslated)
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
            .padding(.vertical, BankStyle.Spacing.small)
        }
        .padding(BankStyle.Spacing.page)
      }
      .background(BankStyle.Colors.page)
      .navigationTitle("Настройки")
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .cancellationAction) {
          Button("Закрыть") { dismiss() }
        }
      }
    }
    .bankAlert(title: bank.alertTitle, message: $bank.alertMessage)
  }

  // MARK: - UI Components

  /// Смена языка пересобирает вкладки, поэтому приложение возвращается на их первые экраны.
  private var languageRow: some View {
    @Bindable var bank = bank
    return Menu {
      Picker("Язык", selection: $bank.language) {
        ForEach(BankAppLanguage.allCases) { Text(verbatim: $0.title).tag($0) }
      }
    } label: {
      rowLabel("Язык", subtitle: bank.language.title, icon: "globe.europe.africa.fill")
    }
    .buttonStyle(.plain)
  }

  private var themeRow: some View {
    @Bindable var bank = bank
    return Menu {
      Picker("Тема", selection: $bank.theme) {
        ForEach(BankAppTheme.allCases) { Text($0.title).tag($0) }
      }
    } label: {
      rowLabel("Тема", subtitle: bank.theme.title, icon: "paintbrush.fill")
    }
    .buttonStyle(.plain)
  }

  // MARK: - Private Methods

  private func section(
    _ title: LocalizedStringKey,
    accessory: LocalizedStringKey? = nil,
    @ViewBuilder rows: () -> some View
  ) -> some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
        Text(title)
          .font(BankStyle.Typography.heading)
          .accessibilityAddTraits(.isHeader)
        Spacer(minLength: .zero)
        if let accessory {
          Button(accessory) {
            bank.showUnavailable()
          }
          .font(.body)
        }
      }
      .padding(.bottom, BankStyle.Spacing.small)
      rows()
    }
    .padding(BankStyle.Spacing.page)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
  }

  private func row(_ title: LocalizedStringKey, subtitle: String? = nil, icon: String) -> some View {
    Button {
      bank.showUnavailable()
    } label: {
      rowLabel(title, subtitle: subtitle, icon: icon)
    }
    .buttonStyle(.plain)
  }

  private func rowLabel(_ title: LocalizedStringKey, subtitle: String?, icon: String) -> some View {
    HStack(spacing: BankStyle.Spacing.page) {
      Image(systemName: icon)
        .font(.title3)
        .foregroundStyle(.white)
        .frame(width: Constants.iconSize, height: Constants.iconSize)
        .background(BankStyle.Colors.accent, in: .circle)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny / 2) {
        Text(title)
          .font(.body)
        if let subtitle {
          Text(subtitle.bankTranslated)
            .font(BankStyle.Typography.label)
            .foregroundStyle(.secondary)
            .lineLimit(1)
        }
      }
      Spacer(minLength: .zero)
      Image(systemName: "chevron.right")
        .font(BankStyle.Typography.body.weight(.semibold))
        .foregroundStyle(.tertiary)
        .accessibilityHidden(true)
    }
    .frame(minHeight: Constants.rowHeight)
    .contentShape(.rect)
  }
}

#Preview {
  BankSettingsView()
    .environment(BankViewModel())
}
