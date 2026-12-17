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
}
