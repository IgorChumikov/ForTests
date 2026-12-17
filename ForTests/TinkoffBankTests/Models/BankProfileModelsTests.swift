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
}
