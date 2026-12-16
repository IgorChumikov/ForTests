import SwiftUI

struct BankSummary: View {
  @Environment(BankViewModel.self) private var model
  var index: Int?
  var body: some View {
    let expenses = model.monthlyExpenses(index: index)
    HStack(spacing: BankStyle.Spacing.medium) {
      NavigationLink {
        BankHistory(filter: index)
      } label: {
        BankPanel {
          VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
            Text(index == nil ? "Все операции" : "По счёту").font(BankStyle.Typography.title)
            Text(monthTitle).font(BankStyle.Typography.detail)
            Text(expenses.reduce(0, +).rubles).font(BankStyle.Typography.detail)
            Spacer(minLength: BankStyle.Spacing.small)
            BankMeter(values: expenses.map(Double.init), colors: BankStyle.Colors.chart)
          }.frame(minHeight: BankStyle.Spacing.summary)
        }
      }
      NavigationLink {
        BankRewards()
      } label: {
        BankPanel {
          VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
            Text("Кэшбэк и бонусы").font(BankStyle.Typography.title).multilineTextAlignment(
              .leading)
            Spacer(minLength: BankStyle.Spacing.small)
            BankPartnerMarks()
          }.frame(minHeight: BankStyle.Spacing.summary)
        }
      }
    }.buttonStyle(.plain)
  }
  private var monthTitle: String {
    let months = [
      "январе", "феврале", "марте", "апреле", "мае", "июне", "июле", "августе", "сентябре",
      "октябре", "ноябре", "декабре",
    ]
    return "Трат в " + months[Calendar(identifier: .gregorian).component(.month, from: .now) - 1]
  }
}
#Preview("Светлая") { NavigationStack { BankSummary() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankSummary() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
