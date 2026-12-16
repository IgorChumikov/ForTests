import Testing
@testable import TinkoffBank

struct DateMonthNameTests {
  @Test func prepositionalMonthNameUsesCalendarMonth() {
    // Given
    let sut = TestClock.now

    // When
    let name = sut.prepositionalMonthName(calendar: TestClock.calendar)

    // Then
    #expect(name == "декабре")
  }
}
