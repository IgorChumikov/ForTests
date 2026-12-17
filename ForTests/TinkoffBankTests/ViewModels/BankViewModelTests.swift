import Foundation
import Testing
@testable import TinkoffBank

@MainActor
struct BankViewModelTests {
  // MARK: - Private Properties

  private let sut = BankViewModel(
    accounts: BankAccount.stubs,
    entries: BankEntry.stubs,
    calendar: TestClock.calendar,
    now: { TestClock.now }
  )

  // MARK: - Transfer

  @Test func transferWithdrawsFromSelectedAccountAndClosesSheet() {
    // Given
    sut.startTransfer(to: "Анна")

    // When
    sut.transfer(amount: 300, to: "Анна")

    // Then
    #expect(sut.account(withID: 0)?.balance == 700)
    #expect(sut.entries.first?.title == "Анна")
    #expect(sut.entries.first?.amount == -300)
    #expect(sut.presentedSheet == nil)
    #expect(sut.alertMessage?.contains("выполнена") == true)
  }

  @Test func transferFailsWhenBalanceIsInsufficient() {
    // Given
    sut.selectedAccountID = 2

    // When
    sut.transfer(amount: 1, to: "Анна")

    // Then
    #expect(sut.account(withID: 2)?.balance == 0)
    #expect(sut.entries.count == BankEntry.stubs.count)
    #expect(sut.alertMessage == "Проверьте счёт и доступный остаток")
  }

  @Test(arguments: [0, -5, 1_000_001])
  func transferRejectsAmountOutOfRange(amount: Int) {
    // When
    sut.transfer(amount: amount, to: "Анна")

    // Then
    #expect(sut.account(withID: 0)?.balance == 1000)
    #expect(sut.alertMessage == "Введите сумму от 1 до 1 000 000 ₽")
  }

  // MARK: - Deposit

  @Test func depositFromOwnAccountMovesMoney() {
    // Given
    sut.open(.deposit, forAccountID: 2)

    // When
    sut.deposit(amount: 400, fromAccountID: 1)

    // Then
    #expect(sut.account(withID: 1)?.balance == 100)
    #expect(sut.account(withID: 2)?.balance == 400)
    #expect(sut.presentedSheet == nil)
  }

  @Test func depositFromOtherBankOnlyAddsMoney() {
    // When
    sut.deposit(amount: 250, fromAccountID: nil)

    // Then
    #expect(sut.account(withID: 0)?.balance == 1250)
    #expect(sut.entries.first?.isIncome == true)
  }

  @Test func depositFromSameAccountIsRejected() {
    // When
    sut.deposit(amount: 100, fromAccountID: 0)

    // Then
    #expect(sut.account(withID: 0)?.balance == 1000)
    #expect(sut.alertMessage == "Проверьте счёт и доступный остаток")
  }

  @Test func depositSourcesExcludeSelectedAccount() {
    // Given
    sut.selectedAccountID = 1

    // When
    let sources = sut.depositSources(isExpanded: true)

    // Then
    #expect(sources.map(\.id) == [0, 2])
  }

  @Test func collapsedDepositSourcesShowOneAccount() {
    // Given
    sut.selectedAccountID = 1

    // When
    let sources = sut.depositSources(isExpanded: false)

    // Then
    #expect(sources.map(\.id) == [0])
    #expect(sut.hasHiddenDepositSources)
  }

  @Test func depositSourceMapsToAccountID() {
    // When
    let own = BankDepositSource.account(id: 2).accountID
    let other = BankDepositSource.otherBank.accountID

    // Then
    #expect(own == 2)
    #expect(other == nil)
  }

  // MARK: - Accounts

  @Test func accountsSplitIntoPrimaryAndHidden() {
    // Then
    #expect(sut.primaryAccounts.map(\.id) == [0, 1])
    #expect(sut.hiddenAccounts.map(\.id) == [2])
  }

  @Test func visibleAccountsDependOnExpansionAndQuery() {
    // Then
    #expect(sut.visibleAccounts(matching: "").count == 2)

    // When
    sut.isAccountListExpanded = true

    // Then
    #expect(sut.visibleAccounts(matching: "").count == 3)
    #expect(sut.visibleAccounts(matching: "копил").map(\.id) == [2])
  }

  @Test func addCardUsesUnusedNumber() {
    // When
    sut.addCard(toAccountID: 0)
    sut.addCard(toAccountID: 0)

    // Then
    let cards = sut.account(withID: 0)?.cards ?? []
    #expect(cards == ["1000", "1001", "1002"])
  }

  @Test func toggleCardBlockingFlipsFlag() {
    // When
    sut.toggleCardBlocking(accountID: 1)

    // Then
    #expect(sut.account(withID: 1)?.isBlocked == true)
  }

  @Test func showUnavailableUsesAbroadMessage() {
    // When
    sut.showUnavailable()

    // Then
    #expect(sut.alertTitle == "Функционал не работает")
    #expect(sut.alertMessage?.contains("за границей") == true)
    #expect(sut.alertMessage?.contains("VPN") == true)
  }

  @Test func dismissingAlertClearsTitle() {
    // Given
    sut.showUnavailable()

    // When
    sut.alertMessage = nil

    // Then
    #expect(sut.alertTitle == nil)
  }

  @Test func depositButtonTitleNamesPayrollAccount() {
    #expect(sut.depositButtonTitle(forAccountID: 0) == "Пополнить\nПолучка")
    #expect(sut.depositButtonTitle(forAccountID: 1) == "Пополнить\nсчёт")
  }

  // MARK: - History

  @Test func monthlyExpensesSumCurrentMonthByCategory() {
    // When
    let all = sut.monthlyExpenses(accountID: nil)
    let first = sut.monthlyExpenses(accountID: 0)

    // Then
    #expect(all == [400, 200])
    #expect(first == [300, 200])
  }

  @Test func entriesMatchingFilterCombinesConditions() {
    // Given
    var filter = BankHistoryFilter(accountID: 0)
    filter.period = .today

    // When
    let entries = sut.entries(matching: filter)

    // Then
    #expect(entries.map(\.title) == ["Кафе", "Такси"])
  }

  @Test func entriesMatchingQueryAndCategory() {
    // Given
    var filter = BankHistoryFilter()
    filter.category = "Рестораны"
    filter.query = "супер"

    // When
    let entries = sut.entries(matching: filter)

    // Then
    #expect(entries.map(\.title) == ["Супермаркет"])
  }

  // MARK: - Rewards and Favorites

  @Test func dailyBonusIsClaimedOnce() {
    // When
    sut.claimDailyBonus()
    sut.claimDailyBonus()

    // Then
    #expect(sut.isDailyBonusClaimed)
    #expect(sut.account(withID: 0)?.bonus == 1)
  }

  @Test func toggleFavoriteAddsAndRemoves() {
    // When
    sut.toggleFavorite("Кино")

    // Then
    #expect(sut.isFavorite("Кино"))

    // When
    sut.toggleFavorite("Кино")

    // Then
    #expect(!sut.isFavorite("Кино"))
  }

  @Test func markMessagesAsReadResetsBadge() {
    // When
    sut.markMessagesAsRead()

    // Then
    #expect(sut.unreadMessageCount == 0)
  }

  // MARK: - History

  @Test func defaultPeriodShowsCurrentMonthOnly() {
    // Given
    var filter = BankHistoryFilter()

    // When
    let month = sut.entries(matching: filter).map(\.title)
    filter.period = .all
    let all = sut.entries(matching: filter).map(\.title)

    // Then
    #expect(!month.contains("Отель"))
    #expect(all.contains("Отель"))
  }

  @Test func entryDaysAreGroupedAndTitledRelativeToNow() {
    // Given
    let filter = BankHistoryFilter()

    // When
    let days = sut.entryDays(matching: filter)

    // Then
    #expect(days.map { sut.title(for: $0) } == ["Сегодня", "Вчера", "14 декабря"])
    #expect(days.first?.total == -500)
  }

  @Test func periodTitleUsesMonthName() {
    // When
    let title = sut.title(for: .month)

    // Then
    #expect(title == "Декабрь")
  }

  @Test func totalsByCategoryExcludeInternalTransfers() {
    // Given
    let entries = BankEntry.stubs + [
      BankEntry(accountID: 0, title: "Между счетами", category: "Переводы", amount: -700, targetAccountID: 1),
    ]

    // When
    let expenses = sut.totalsByCategory(of: entries, isIncome: false)
    let income = sut.totalsByCategory(of: entries, isIncome: true)

    // Then
    #expect(expenses == [9000, 400, 200])
    #expect(income == [5000])
  }

  @Test func installmentCandidatesAreLargeExpenses() {
    // When
    let candidates = sut.installmentCandidates(in: BankEntry.stubs)

    // Then
    #expect(candidates.map(\.title) == ["Отель"])
  }
}
