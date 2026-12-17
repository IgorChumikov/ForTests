import Foundation

/// Категория кэшбэка в ленте над предложениями.
struct BankRewardCategory: Identifiable, Hashable {
  let title: String
  let icon: String

  var id: String { title }
}
