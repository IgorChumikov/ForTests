import Foundation
import Testing
@testable import TinkoffBank

@MainActor
struct BankCardTests {
  // MARK: - Private Properties

  private let sut = BankViewModel(
    accounts: [
      BankAccount(id: 0, name: "Получка", balance: 1000, cards: ["1000", "1184"]),
      BankAccount(id: 1, name: "Основной", balance: 500, cards: ["1001"]),
    ],
    entries: [],
    calendar: TestClock.calendar,
    now: { TestClock.now }
  )

  // MARK: - Settings

  @Test func settingsHaveDefaultsUntilChanged() {
    // When
    sut.updateSettings(forCard: "1184") { $0.isFrozen = true }

    // Then
    #expect(sut.settings(forCard: "1000") == BankCardSettings())
    #expect(sut.settings(forCard: "1184").isFrozen)
    #expect(sut.settings(forCard: "1184").isPinRequired)
  }

  // MARK: - Cards

  @Test func allCardsFollowAccountOrder() {
    #expect(sut.allCards == ["1000", "1184", "1001"])
    #expect(sut.account(forCard: "1001")?.id == 1)
  }

  @Test func moveCardRelinksItToAnotherAccount() {
    // When
    sut.moveCard("1184", toAccountID: 1)

    // Then
    #expect(sut.account(withID: 0)?.cards == ["1000"])
    #expect(sut.account(withID: 1)?.cards == ["1001", "1184"])
  }

  @Test func reissueReplacesNumberAndKeepsSettings() {
    // Given
    sut.updateSettings(forCard: "1184") {
      $0.isBlocked = true
      $0.monthlyLimit = 30_000
    }

    // When
    let number = sut.reissueCard("1184")

    // Then
    #expect(number == "1002")
    #expect(sut.account(withID: 0)?.cards == ["1000", "1002"])
    #expect(sut.settings(forCard: "1002").monthlyLimit == 30_000)
    #expect(sut.settings(forCard: "1002").isBlocked == false)
  }

  @Test func addCardSkipsNumbersOfOtherAccounts() {
    // When
    sut.addCard(toAccountID: 1)

    // Then
    #expect(sut.account(withID: 1)?.cards == ["1001", "1002"])
  }

  // MARK: - Requisites

  @Test func requisitesAreStableDemoValues() {
    let requisites = BankCardRequisites(digits: "1960")

    #expect(requisites == BankCardRequisites(digits: "1960"))
    #expect(requisites.number.hasPrefix("9999 "))
    #expect(requisites.number.hasSuffix(" 1960"))
    #expect(requisites.number.count == 19)
    #expect(requisites.expiry.count == 5)
    #expect(requisites.cvc.count == 3)
  }
}
