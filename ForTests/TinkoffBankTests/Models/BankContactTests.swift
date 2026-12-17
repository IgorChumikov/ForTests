import Testing
@testable import TinkoffBank

struct BankContactTests {
  @Test func initialsUseFirstTwoWords() {
    // Given
    let sut = BankContact(name: "Мария Петрова Сергеевна")

    // When
    let initials = sut.initials

    // Then
    #expect(initials == "МП")
  }

  @Test func formattedPhoneGroupsTenDigits() {
    // Given
    let sut = BankContact(name: "Анна", phone: "900 111 22 33")

    // When
    let phone = sut.formattedPhone

    // Then
    #expect(phone == "+7 900 111-22-33")
  }

  @Test func formattedPhoneKeepsNonStandardNumber() {
    // When
    let phone = BankContact.format(phone: "112")

    // Then
    #expect(phone == "+7 112")
  }

  @Test func accountIncomeTextShowsYield() {
    // Given
    let savings = BankAccount(id: 0, name: "Копилка", balance: 0, income: 253)
    let investments = BankAccount(id: 1, name: "Инвестиции", balance: 0, income: 7, yieldPercent: 10.27)
    let plain = BankAccount(id: 2, name: "Счёт", balance: 0)

    // Then
    #expect(savings.incomeText == "+253\u{a0}₽")
    #expect(investments.incomeText?.hasPrefix("+7\u{a0}₽ · 10,27") == true)
    #expect(plain.incomeText == nil)
  }
}
