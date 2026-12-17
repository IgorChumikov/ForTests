import Foundation
import Observation

/// Общее состояние демо-банка: счета, операции, избранное, открытый лист и алерт.
@MainActor
@Observable
final class BankViewModel {
  // MARK: - Constants

  private enum Constants {
    static let amountRange = 1...1_000_000
    static let cardNumberRange = 1000...9999
    static let collapsedAccountCount = 2
    static let collapsedDepositSourceCount = 1
    static let payrollAccountName = "Получка"
    static let transferCategory = "Переводы"
    static let incomeCategory = "Доходы"
    static let depositTitle = "Пополнение"
    /// Траты от этой суммы можно перевести в рассрочку.
    static let installmentThreshold = 2000
  }

  /// Заголовок и текст для функций, которых нет в приложении.
  nonisolated static var unavailableTitle: String { String(localized: "Функционал не работает") }
  nonisolated static var unavailableMessage: String { String(
    localized: "Скорее всего, вы находитесь за границей, или отключите VPN и перезагрузите приложение, после этого всё заработает."
  ) }

  // MARK: - Public Properties

  var accounts: [BankAccount]
  private(set) var entries: [BankEntry]
  private(set) var favorites: Set<String> = []
  /// Настройки карт по последним цифрам номера.
  private(set) var cardSettings: [String: BankCardSettings] = [:]
  var unreadMessageCount = 1
  var theme: BankAppTheme = .system
  /// Язык интерфейса; выбор сохраняется между запусками.
  var language = BankAppLanguage.current {
    didSet { BankAppLanguage.current = language }
  }
  var isAccountListExpanded = false
  var selectedAccountID: Int
  var cashbackAccountID: Int
  private(set) var isDailyBonusClaimed = false
  var presentedSheet: BankSheet?
  /// Текст алерта; `nil` скрывает алерт и сбрасывает заголовок.
  var alertMessage: String? {
    didSet {
      if alertMessage == nil { alertTitle = nil }
    }
  }
  /// Жирный заголовок алерта. Без него жирным показывается сам текст.
  private(set) var alertTitle: String?

  /// Текущая дата приложения: в демо — 15 января 2027 года.
  var today: Date { now() }

  var selectedAccount: BankAccount {
    accounts[accountIndex(for: selectedAccountID) ?? 0]
  }

  /// Категории операций для фильтра истории, по алфавиту.
  var entryCategories: [String] {
    Set(entries.map(\.category)).sorted()
  }

  // MARK: - Private Properties

  private let calendar: Calendar
  private let now: () -> Date

  // MARK: - Initialization

  init(
    accounts: [BankAccount] = BankAccount.samples,
    entries: [BankEntry]? = nil,
    calendar: Calendar = .current,
    now: @escaping () -> Date = BankDemoDate.now
  ) {
    self.accounts = accounts
    self.entries = entries ?? BankEntry.samples(relativeTo: now())
    self.calendar = calendar
    self.now = now
    selectedAccountID = accounts.first?.id ?? 0
    cashbackAccountID = accounts.first?.id ?? 0
  }

  // MARK: - Public Methods

  func accountIndex(for id: Int) -> Int? {
    accounts.firstIndex { $0.id == id }
  }

  func account(withID id: Int) -> BankAccount? {
    accountIndex(for: id).map { accounts[$0] }
  }

  /// Счета для главного экрана: свёрнутый список, полный список или результат поиска.
  func visibleAccounts(matching query: String) -> [BankAccount] {
    guard query.isEmpty else {
      return accounts.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }
    return isAccountListExpanded ? accounts : Array(accounts.prefix(Constants.collapsedAccountCount))
  }

  /// Счета, которые видны на главном экране всегда.
  var primaryAccounts: [BankAccount] {
    Array(accounts.prefix(Constants.collapsedAccountCount))
  }

  /// Счета под кнопкой «Скрытые счета».
  var hiddenAccounts: [BankAccount] {
    Array(accounts.dropFirst(Constants.collapsedAccountCount))
  }

  func showsBonusBadge(for account: BankAccount) -> Bool {
    accounts.prefix(Constants.collapsedAccountCount).contains { $0.id == account.id }
  }

  /// Подпись кнопки пополнения: для зарплатного счёта указывается его название.
  func depositButtonTitle(forAccountID id: Int) -> String {
    account(withID: id)?.name == Constants.payrollAccountName
      ? String(localized: "Пополнить\n\(Constants.payrollAccountName.bankTranslated)")
      : String(localized: "Пополнить\nсчёт")
  }

  /// Счета, с которых можно пополнить выбранный.
  func depositSources(isExpanded: Bool) -> [BankAccount] {
    let candidates = accounts.filter { $0.id != selectedAccountID }
    return isExpanded ? candidates : Array(candidates.prefix(Constants.collapsedDepositSourceCount))
  }

  /// В свёрнутом списке источников пополнения есть скрытые счета.
  var hasHiddenDepositSources: Bool {
    depositSources(isExpanded: true).count > Constants.collapsedDepositSourceCount
  }

  /// Суммы трат текущего месяца по категориям, по убыванию.
  /// - Parameter accountID: Счёт или `nil` для всех счетов.
  func monthlyExpenses(accountID: Int?) -> [Int] {
    let currentDate = now()
    let expenses = entries.filter { entry in
      entry.isExpense
        && (accountID == nil || entry.accountID == accountID)
        && calendar.isDate(entry.date, equalTo: currentDate, toGranularity: .month)
    }
    return totalsByCategory(of: expenses)
  }

  func entries(matching filter: BankHistoryFilter) -> [BankEntry] {
    entries.filter { entry in
      isEntry(entry, relatedTo: filter.accountID)
        && (filter.category == nil || entry.category == filter.category)
        && (filter.query.isEmpty || entry.title.localizedCaseInsensitiveContains(filter.query))
        && isEntry(entry, in: filter.period)
    }
  }

  /// Операции по дням, от новых к старым.
  func entryDays(matching filter: BankHistoryFilter) -> [BankEntryDay] {
    Dictionary(grouping: entries(matching: filter)) { calendar.startOfDay(for: $0.date) }
      .map { BankEntryDay(date: $0.key, entries: $0.value.sorted { $0.date > $1.date }) }
      .sorted { $0.date > $1.date }
  }

  /// Заголовок секции: «Сегодня», «Вчера» или дата вида «14 января».
  func title(for day: BankEntryDay) -> String {
    if calendar.isDate(day.date, inSameDayAs: now()) {
      return String(localized: "Сегодня")
    }
    if let yesterday = calendar.date(byAdding: .day, value: -1, to: now()),
      calendar.isDate(day.date, inSameDayAs: yesterday) {
      return String(localized: "Вчера")
    }
    return day.date.formatted(.dateTime.day().month(.wide).locale(BankAppLanguage.current.locale))
  }

  /// Подпись фильтра периода: «Сегодня», название текущего месяца или «Весь период».
  func title(for period: BankHistoryPeriod) -> String {
    switch period {
    case .today: String(localized: "Сегодня")
    case .month: now().standaloneMonthName(calendar: calendar)
    case .all: String(localized: "Весь период")
    }
  }

  /// Суммы трат или доходов по категориям, по убыванию. Переводы между своими счетами не учитываются.
  func totalsByCategory(of entries: [BankEntry], isIncome: Bool) -> [Int] {
    totalsByCategory(of: entries.filter { isIncome ? $0.isIncome : $0.isExpense })
  }

  /// Траты, которые можно перевести в рассрочку.
  func installmentCandidates(in entries: [BankEntry]) -> [BankEntry] {
    entries.filter { $0.isExpense && -$0.amount >= Constants.installmentThreshold }
  }

  func open(_ sheet: BankSheet, forAccountID id: Int) {
    selectedAccountID = id
    presentedSheet = sheet
  }

  func startTransfer(to recipient: String?) {
    presentedSheet = .transfer(recipient: recipient)
  }

  /// Пополняет выбранный счёт с другого своего счёта или из другого банка.
  /// - Parameters:
  ///   - amount: Сумма в рублях.
  ///   - sourceID: Свой счёт-источник или `nil` для другого банка.
  func deposit(amount: Int, fromAccountID sourceID: Int?) {
    guard isValid(amount: amount) else { return }
    if let sourceID {
      guard
        sourceID != selectedAccountID,
        let sourceIndex = accountIndex(for: sourceID),
        accounts[sourceIndex].balance >= amount
      else {
        alertMessage = String(localized: "Проверьте счёт и доступный остаток")
        return
      }
      withdraw(amount, at: sourceIndex, title: selectedAccount.name)
    }
    guard let targetIndex = accountIndex(for: selectedAccountID) else { return }
    accounts[targetIndex].balance += amount
    entries.insert(
      BankEntry(
        accountID: selectedAccountID,
        title: Constants.depositTitle,
        category: Constants.incomeCategory,
        amount: amount,
        date: now()
      ),
      at: 0
    )
    finishOperation(amount: amount)
  }

  /// Переводит деньги с выбранного счёта получателю.
  func transfer(amount: Int, to recipient: String) {
    guard isValid(amount: amount) else { return }
    guard
      let sourceIndex = accountIndex(for: selectedAccountID),
      accounts[sourceIndex].balance >= amount
    else {
      alertMessage = String(localized: "Проверьте счёт и доступный остаток")
      return
    }
    withdraw(amount, at: sourceIndex, title: recipient)
    finishOperation(amount: amount)
  }

  func isFavorite(_ title: String) -> Bool {
    favorites.contains(title)
  }

  func toggleFavorite(_ title: String) {
    if !favorites.insert(title).inserted {
      favorites.remove(title)
    }
  }

  /// Выпускает карту со свободным четырёхзначным номером.
  func addCard(toAccountID id: Int) {
    guard let index = accountIndex(for: id), let number = unusedCardNumber() else { return }
    accounts[index].cards.append(number)
  }

  // MARK: - Cards

  /// Все карты пользователя в порядке счетов.
  var allCards: [String] {
    accounts.flatMap(\.cards)
  }

  /// Счёт, к которому привязана карта.
  func account(forCard digits: String) -> BankAccount? {
    accounts.first { $0.cards.contains(digits) }
  }

  func settings(forCard digits: String) -> BankCardSettings {
    cardSettings[digits] ?? BankCardSettings()
  }

  func updateSettings(forCard digits: String, _ update: (inout BankCardSettings) -> Void) {
    var settings = settings(forCard: digits)
    update(&settings)
    cardSettings[digits] = settings
  }

  /// Перепривязывает карту к другому счёту.
  func moveCard(_ digits: String, toAccountID id: Int) {
    guard
      let sourceIndex = accounts.firstIndex(where: { $0.cards.contains(digits) }),
      accounts[sourceIndex].id != id,
      let targetIndex = accountIndex(for: id)
    else { return }
    accounts[sourceIndex].cards.removeAll { $0 == digits }
    accounts[targetIndex].cards.append(digits)
  }

  /// Перевыпускает карту: новый номер на том же месте, настройки сохраняются,
  /// блокировка и заморозка снимаются.
  /// - Returns: Последние цифры новой карты.
  @discardableResult
  func reissueCard(_ digits: String) -> String? {
    guard
      let accountIndex = accounts.firstIndex(where: { $0.cards.contains(digits) }),
      let cardIndex = accounts[accountIndex].cards.firstIndex(of: digits),
      let number = unusedCardNumber()
    else { return nil }
    accounts[accountIndex].cards[cardIndex] = number
    var settings = cardSettings.removeValue(forKey: digits) ?? BankCardSettings()
    settings.isBlocked = false
    settings.isFrozen = false
    cardSettings[number] = settings
    return number
  }

  func toggleCardBlocking(accountID id: Int) {
    guard let index = accountIndex(for: id) else { return }
    accounts[index].isBlocked.toggle()
  }

  /// Начисляет ежедневный бонус на счёт для кэшбэка, один раз.
  func claimDailyBonus() {
    guard !isDailyBonusClaimed, let index = accountIndex(for: cashbackAccountID) else { return }
    accounts[index].bonus += 1
    isDailyBonusClaimed = true
  }

  /// Показывает сообщение о том, что функция сейчас не работает.
  func showUnavailable() {
    alertTitle = Self.unavailableTitle
    alertMessage = Self.unavailableMessage
  }

  func markMessagesAsRead() {
    unreadMessageCount = 0
  }

  // MARK: - Private Methods

  /// Номер карты, не занятый ни на одном счёте.
  private func unusedCardNumber() -> String? {
    let usedNumbers = Set(allCards)
    return Constants.cardNumberRange.lazy.map(String.init).first { !usedNumbers.contains($0) }
  }

  private func isValid(amount: Int) -> Bool {
    guard Constants.amountRange.contains(amount) else {
      alertMessage = String(localized: "Введите сумму от 1 до 1 000 000 ₽")
      return false
    }
    return true
  }

  private func isEntry(_ entry: BankEntry, in period: BankHistoryPeriod) -> Bool {
    switch period {
    case .today: calendar.isDate(entry.date, inSameDayAs: now())
    case .month: calendar.isDate(entry.date, equalTo: now(), toGranularity: .month)
    case .all: true
    }
  }

  /// Операция относится к счёту, если списана с него или зачислена на него переводом.
  private func isEntry(_ entry: BankEntry, relatedTo accountID: Int?) -> Bool {
    guard let accountID else { return true }
    return entry.accountID == accountID || entry.targetAccountID == accountID
  }

  private func totalsByCategory(of entries: [BankEntry]) -> [Int] {
    Dictionary(grouping: entries, by: \.category).values
      .map { group in group.reduce(0) { $0 + abs($1.amount) } }
      .sorted(by: >)
  }

  private func withdraw(_ amount: Int, at index: Int, title: String) {
    accounts[index].balance -= amount
    entries.insert(
      BankEntry(
        accountID: accounts[index].id,
        title: title,
        category: Constants.transferCategory,
        amount: -amount,
        date: now()
      ),
      at: 0
    )
  }

  private func finishOperation(amount: Int) {
    presentedSheet = nil
    alertMessage = String(localized: "Операция выполнена на \(amount.rubles)")
  }
}
