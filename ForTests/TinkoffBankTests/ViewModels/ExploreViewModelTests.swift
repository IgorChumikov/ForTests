import Testing
@testable import TinkoffBank

@MainActor
struct ExploreViewModelTests {
  @Test func shoppingCategoryFiltersProducts() {
    // Given
    let sut = ExploreViewModel(kind: .shopping)

    // When
    sut.toggleCategory("Электроника")

    // Then
    #expect(!sut.items.isEmpty)
    #expect(sut.items.allSatisfy { $0.category == "Электроника" })
  }

  @Test func secondTapOnCategoryResetsFilter() {
    // Given
    let sut = ExploreViewModel(kind: .shopping)
    let all = sut.items.count
    sut.toggleCategory("Одежда")

    // When
    sut.toggleCategory("Одежда")

    // Then
    #expect(sut.selectedCategory == nil)
    #expect(sut.items.count == all)
  }

  @Test func travelIgnoresCategory() {
    // Given
    let sut = ExploreViewModel(kind: .travel)
    let routes = sut.items

    // When
    sut.toggleCategory("Электроника")

    // Then
    #expect(sut.items == routes)
  }
}
