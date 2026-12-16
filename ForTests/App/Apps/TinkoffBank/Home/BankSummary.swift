import SwiftUI

struct BankSummary: View {
  @Environment(BankViewModel.self) private var model
  var index: Int?
  var body: some View {
    let expenses = model.entries.filter { entry in
      (index == nil || entry.account == index) && entry.amount < 0
    }.map { -$0.amount }
    HStack(spacing: 12) {
      NavigationLink {
        BankHistory(filter: index)
      } label: {
        BankPanel {
          Text("Операции").font(.headline)
          Text(expenses.reduce(0, +).rubles).font(.headline)
          BankMeter(values: expenses.map(Double.init))
        }
      }
      NavigationLink {
        BankRewards()
      } label: {
        BankPanel {
          Text("Кэшбэк").font(.headline)
          Text(model.accounts[index ?? 0].bonus.rubles).font(.headline)
          BankMeter(values: [2, 1, 1], colors: [.indigo, .mint, .orange])
        }
      }
    }.buttonStyle(.plain)
  }
}
#Preview("Светлая") { NavigationStack { BankSummary() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankSummary() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
