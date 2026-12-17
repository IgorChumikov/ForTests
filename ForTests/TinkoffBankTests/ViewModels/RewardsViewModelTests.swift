import Testing
@testable import TinkoffBank

@MainActor
struct RewardsViewModelTests {
  // MARK: - Private Properties

  private let sut = RewardsViewModel(monthName: "декабре")

  // MARK: - Tests

  @Test func offerTitleUsesMonthName() {
    // When
    let title = sut.offers.first?.title

    // Then
    #expect(title == "Повышенный кэшбэк\nв декабре")
  }

  @Test func categoryFiltersBrandsAndKeepsGeneralOffers() {
    // Given
    sut.toggleCategory("Авто")

    // When
    let brands = sut.brands.map(\.name)
    let offers = sut.offers.map(\.title)

    // Then
    #expect(brands == ["АЗС рядом"])
    #expect(offers == ["Повышенный кэшбэк\nна топливо", "Бонусы за участие\nв промоакциях"])
  }

  @Test func toggleSameCategoryResetsSelection() {
    // Given
    sut.toggleCategory("Еда")

    // When
    sut.toggleCategory("Еда")

    // Then
    #expect(sut.selectedCategory == nil)
  }

  @Test func queryFiltersBrandsByName() {
    // Given
    sut.query = "аптека"

    // When
    let brands = sut.brands.map(\.name)

    // Then
    #expect(brands == ["Аптека"])
  }

  @Test func visitedDaysCountTodayAfterClaim() {
    // When
    let before = sut.visitedDays(isTodayClaimed: false)
    let after = sut.visitedDays(isTodayClaimed: true)

    // Then
    #expect(before == 1)
    #expect(after == 2)
  }
}
