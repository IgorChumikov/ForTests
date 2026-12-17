import Testing
@testable import TinkoffBank

struct BankEntryTests {
  @Test func signedRublesUsesPlusAndTypographicMinus() {
    // Given
    let income = 1487
    let expense = -800

    // When
    let incomeText = income.signedRubles
    let expenseText = expense.signedRubles

    // Then
    #expect(incomeText == "+1\u{00A0}487\u{00A0}₽")
    #expect(expenseText == "\u{2212}800\u{00A0}₽")
  }

  @Test func internalTransferIsNeitherIncomeNorExpense() {
    // Given
    let sut = BankEntry(accountID: 0, title: "Между счетами", category: "Переводы", amount: -88, targetAccountID: 2)

    // When
    let text = sut.formattedAmount

    // Then
    #expect(!sut.isIncome)
    #expect(!sut.isExpense)
    #expect(text == "88\u{00A0}₽")
  }
}
