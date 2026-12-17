import SwiftUI
import Testing
@testable import TinkoffBank

@MainActor
struct BankProfileModelsTests {
  @Test func themeMapsToColorScheme() {
    #expect(BankAppTheme.system.colorScheme == nil)
    #expect(BankAppTheme.light.colorScheme == .light)
    #expect(BankAppTheme.dark.colorScheme == .dark)
  }

  @Test func themeDefaultsToSystem() {
    #expect(BankViewModel().theme == .system)
  }

  @Test func sampleIdentifiersAreUnique() {
    #expect(Set(BankDocument.samples.map(\.id)).count == BankDocument.samples.count)
    #expect(Set(BankHelpTopic.samples.map(\.id)).count == BankHelpTopic.samples.count)
  }

  @Test func onlyCardDetailsTopicOpensCard() {
    #expect(BankHelpTopic.samples.filter(\.opensCard).map(\.title) == ["Детали карты"])
  }

  @Test func demoDateIsFifteenthOfJanuary2027() {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Moscow")!
    let parts = calendar.dateComponents([.year, .month, .day], from: BankDemoDate.start)

    #expect(parts.year == 2027 && parts.month == 1 && parts.day == 15)
    #expect(BankDemoDate.now() >= BankDemoDate.start)
  }

  @Test func sampleEntriesStayWithinFirstHalfOfJanuary() {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Moscow")!
    let days = BankEntry.samples(relativeTo: BankDemoDate.start).map {
      calendar.dateComponents([.year, .month, .day], from: $0.date)
    }

    #expect(days.allSatisfy { $0.year == 2027 && $0.month == 1 && (1...15).contains($0.day ?? 0) })
  }
}
