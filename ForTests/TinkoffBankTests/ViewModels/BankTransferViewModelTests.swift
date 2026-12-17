import Testing
@testable import TinkoffBank

@MainActor
struct BankTransferViewModelTests {
  // MARK: - Private Properties

  private let sut = BankTransferViewModel(
    contacts: [
      BankContact(name: "Анна", phone: "900 111 22 33"),
      BankContact(name: "Борис", phone: "900 444 55 66"),
    ]
  )

  // MARK: - Tests

  @Test func filtersContactsByName() {
    // When
    sut.query = "анн"

    // Then
    #expect(sut.filteredContacts.map(\.name) == ["Анна"])
  }

  @Test func filtersContactsByPhoneDigits() {
    // When
    sut.query = "44455"

    // Then
    #expect(sut.filteredContacts.map(\.name) == ["Борис"])
  }

  @Test func queryBecomesPhoneAfterTenDigits() {
    // When
    sut.query = "900 111 22 3"

    // Then
    #expect(!sut.canUseQueryAsPhone)

    // When
    sut.query = "900 111 22 33"

    // Then
    #expect(sut.canUseQueryAsPhone)
  }

  @Test func queryPhoneIsFormattedFromLastTenDigits() {
    // When
    sut.query = "+7 (900) 111-22-33"

    // Then
    #expect(sut.queryPhone == "+7 900 111-22-33")
  }

  @Test func shortQueryHasNoPhone() {
    // When
    sut.query = "900"

    // Then
    #expect(sut.queryPhone == nil)
  }
}
