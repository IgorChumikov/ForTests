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
    static let payrollAccountName = "Получка"
    static let transferCategory = "Переводы"
    static let incomeCategory = "Доходы"
    static let depositTitle = "Пополнение"
  }

  // MARK: - Public Properties

  var accounts: [BankAccount]
  private(set) var entries: [BankEntry]
  private(set) var favorites: Set<String> = []
  var unreadMessageCount = 1
  var isAccountListExpanded = false
  var selectedAccountID: Int
  var cashbackAccountID: Int
  private(set) var isDailyBonusClaimed = false
  var presentedSheet: BankSheet?
  var alertMessage: String?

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
    now: @escaping () -> Date = { .now }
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

  func showsBonusBadge(for account: BankAccount) -> Bool {
    accounts.prefix(Constants.collapsedAccountCount).contains { $0.id == account.id }
  }

  /// Подпись кнопки пополнения: для зарплатного счёта указывается его название.
  func depositButtonTitle(forAccountID id: Int) -> String {
    account(withID: id)?.name == Constants.payrollAccountName
      ? String(localized: "Пополнить\n\(Constants.payrollAccountName)")
      : String(localized: "Пополнить\nсчёт")
  }

  /// Счета, с которых можно пополнить выбранный.
  func depositSources(isExpanded: Bool) -> [BankAccount] {
    let candidates = accounts.filter { $0.id != selectedAccountID }
    return isExpanded ? candidates : Array(candidates.prefix(Constants.collapsedAccountCount))
  }

  /// Суммы трат текущего месяца по категориям, по убыванию.
  /// - Parameter accountID: Счёт или `nil` для всех счетов.
  func monthlyExpenses(accountID: Int?) -> [Int] {
    let currentDate = now()
    let expenses = entries.filter { entry in
      entry.amount < 0
        && (accountID == nil || entry.accountID == accountID)
        && calendar.isDate(entry.date, equalTo: currentDate, toGranularity: .month)
    }
    return Dictionary(grouping: expenses, by: \.category).values
      .map { group in group.reduce(0) { $0 - $1.amount } }
      .sorted(by: >)
  }

  func entries(matching filter: BankHistoryFilter) -> [BankEntry] {
    entries.filter { entry in
      (filter.accountID == nil || entry.accountID == filter.accountID)
        && (filter.category == nil || entry.category == filter.category)
        && (filter.query.isEmpty || entry.title.localizedCaseInsensitiveContains(filter.query))
        && (!filter.isTodayOnly || calendar.isDate(entry.date, inSameDayAs: now()))
    }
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
    guard let index = accountIndex(for: id) else { return }
    let usedNumbers = Set(accounts[index].cards)
    guard
      let number = Constants.cardNumberRange.lazy.map(String.init).first(where: {
        !usedNumbers.contains($0)
      })
    else { return }
    accounts[index].cards.append(number)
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

  func markMessagesAsRead() {
    unreadMessageCount = 0
  }

  // MARK: - Private Methods

  private func isValid(amount: Int) -> Bool {
    guard Constants.amountRange.contains(amount) else {
      alertMessage = String(localized: "Введите сумму от 1 до 1 000 000 ₽")
      return false
    }
    return true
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
    alertMessage = String(localized: "Демооперация выполнена на \(amount.rubles)")
  }
}
