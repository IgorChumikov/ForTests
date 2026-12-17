import SwiftUI

/// Экран счёта: карты, действия, сводка, бонусы, настройки, лимиты, реквизиты и детали.
struct BankDetailsView: View {
  // MARK: - Constants

  private enum Constants {
    static let cardWidth: CGFloat = 70
    static let offerHeight: CGFloat = 120
    static let offerWidth: CGFloat = 135
    static let incomeTileWidth: CGFloat = 82
    static var bonusOffers: [String] { [
      String(localized: "До 30%"),
      String(localized: "Категории месяца"),
      String(localized: "Партнёры"),
    ] }
    static var incomeSources: [String] { [
      String(localized: "Зарплата"),
      String(localized: "Пенсия"),
      String(localized: "Выплаты"),
      String(localized: "Пособия"),
    ] }
    static let otherBanksLimit = 100_000
    static let ownATMLimit = 500_000
  }

  // MARK: - Public Properties

  let accountID: Int

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var isConfirmingCardStatus = false

  private var contractNumber: String { "0000\(accountID)" }

  // MARK: - Initialization

  init(accountID: Int = 0) {
    self.accountID = accountID
  }

  // MARK: - Body

  var body: some View {
    if let index = bank.accountIndex(for: accountID) {
      content(index: index)
    } else {
      ContentUnavailableView("Счёт не найден", systemImage: "exclamationmark.triangle")
    }
  }

  // MARK: - Private Methods

  private func content(index: Int) -> some View {
    @Bindable var bank = bank
    let account = bank.accounts[index]
    return ScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        headerPanel(account: account, name: $bank.accounts[index].name)
        BankActionsView(accountID: accountID)
        BankSummaryView(accountID: accountID)
        bonusesPanel
        settingsPanel(index: index)
        limitsPanel
        requisitesPanel
        detailsPanel(account: account)
      }
      .padding()
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(account.name.bankTranslated + " · " + account.balanceText)
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
    .confirmationDialog("Изменить статус карты?", isPresented: $isConfirmingCardStatus) {
      Button("Подтвердить") { bank.toggleCardBlocking(accountID: accountID) }
    }
    .onAppear { bank.selectedAccountID = accountID }
  }

  private func headerPanel(account: BankAccount, name: Binding<String>) -> some View {
    BankPanelView(fill: .indigo) {
      // Показываем название на языке приложения; правка сохраняет введённый текст как есть.
      TextField("Название", text: Binding(get: { name.wrappedValue.bankTranslated }, set: { name.wrappedValue = $0 }))
        .font(BankStyle.Typography.cardTitle)
      Text(account.balanceText)
        .font(.largeTitle.bold())
      if let dollarText = account.dollarText {
        Text(dollarText)
          .font(BankStyle.Typography.body.monospacedDigit())
          .opacity(0.75)
      }
      BankCarouselView {
        ForEach(account.cards, id: \.self) { digits in
          Button {
            bank.presentedSheet = .card(digits: digits)
          } label: {
            BankCardView(digits: digits, color: .teal)
              .frame(width: Constants.cardWidth)
          }
        }
        Button("Добавить", systemImage: "plus.circle.fill") {
          bank.addCard(toAccountID: accountID)
        }
        .labelStyle(.iconOnly)
        .font(.title)
      }
    }
    .foregroundStyle(.white)
  }

  private var bonusesPanel: some View {
    BankPanelView {
      NavigationLink("Бонусы по счёту", destination: BankRewardsView())
        .font(BankStyle.Typography.cardTitle)
      BankCarouselView {
        ForEach(Constants.bonusOffers, id: \.self) { title in
          BankOfferView(title: title, height: Constants.offerHeight)
            .frame(width: Constants.offerWidth)
        }
      }
    }
  }

  private func settingsPanel(index: Int) -> some View {
    @Bindable var bank = bank
    return BankPanelView {
      Toggle("Автопополнение", isOn: $bank.accounts[index].isAutoDepositEnabled)
      Text("Получать деньги")
        .font(BankStyle.Typography.cardTitle)
      BankCarouselView {
        ForEach(Constants.incomeSources, id: \.self) { name in
          BankTileView(title: name, icon: "banknote") {
            bank.alertMessage = String(localized: "\(name) · договор \(contractNumber)")
          }
          .frame(width: Constants.incomeTileWidth)
        }
      }
      Picker("Куда зачислять кэшбэк", selection: $bank.cashbackAccountID) {
        ForEach(bank.accounts) { Text($0.name.bankTranslated).tag($0.id) }
      }
      Toggle("Округление покупок", isOn: $bank.accounts[index].isRoundingEnabled)
      Button("Добавить карту для близких") { bank.addCard(toAccountID: accountID) }
    }
  }

  private var limitsPanel: some View {
    BankPanelView {
      Text("Лимиты на снятие")
        .font(BankStyle.Typography.cardTitle)
      Label(
        "\(Constants.otherBanksLimit.rubles) в других банках",
        systemImage: "gauge.with.dots.needle.67percent"
      )
      Label(
        "\(Constants.ownATMLimit.rubles) в своих банкоматах",
        systemImage: "gauge.with.dots.needle.67percent"
      )
      Button("Все лимиты") { bank.alertMessage = String(localized: "Переводы до 1 000 000 ₽ за операцию") }
    }
  }

  private var requisitesPanel: some View {
    BankPanelView {
      ShareLink(item: String(localized: "Договор \(contractNumber)")) {
        Label("Реквизиты · \(contractNumber)", systemImage: "square.and.arrow.up")
      }
      HStack(spacing: BankStyle.Spacing.small) {
        Button("QR-код") { bank.presentedSheet = .scan }
        Spacer(minLength: .zero)
        ShareLink(item: "https://example.com/account/\(accountID)") { Text("Ссылка") }
      }
    }
  }

  private func detailsPanel(account: BankAccount) -> some View {
    BankPanelView {
      Text("Детали счёта")
        .font(BankStyle.Typography.cardTitle)
      NavigationLink("Выписка по счёту") { BankHistoryView(accountID: accountID) }
      Button("Тариф") { bank.alertMessage = String(localized: "Обслуживание · 0 ₽ в месяц") }
      Button("Заказать справку") {
        bank.alertMessage = String(localized: "Остаток на счёте · \(account.balanceText)")
      }
      Button("Услуги") { bank.alertMessage = String(localized: "Уведомления подключены") }
      if !account.cards.isEmpty {
        Button(
          account.isBlocked ? "Разблокировать карту" : "Заблокировать карту",
          role: .destructive
        ) {
          isConfirmingCardStatus = true
        }
      }
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankDetailsView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankDetailsView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
