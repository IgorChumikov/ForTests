import SwiftUI

struct BankEntry: Identifiable {
  let id = UUID()
  let account: Int
  let title: String
  let category: String
  let amount: Int
  var date = Date.now
}
