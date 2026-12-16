import Testing
@testable import TinkoffBank

@MainActor
struct PaymentsViewModelTests {
  // MARK: - Private Properties

  private let sut = PaymentsViewModel()

  // MARK: - Tests

  @Test func searchIgnoresWhitespaceOnlyQuery() {
    // When
    sut.query = "   "

    // Then
    #expect(sut.searchResults.isEmpty)
  }

  @Test func searchReturnsUniqueServices() {
    // When
    sut.query = "между"

    // Then
    let titles = sut.searchResults.map(\.title)
    #expect(titles == ["Между счетами"])
  }

  @Test func searchFindsFavoritesAndSections() {
    // When
    sut.query = "получка"

    // Then
    #expect(sut.searchResults.count == 2)
  }

  @Test func removeFavoriteDropsSuggestion() throws {
    // Given
    let suggested = try #require(sut.favorites.first { sut.isSuggested($0) })

    // When
    sut.removeFavorite(suggested)

    // Then
    #expect(!sut.favorites.contains(suggested))
    #expect(!sut.isSuggested(suggested))
  }
}
