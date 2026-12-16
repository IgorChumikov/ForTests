import SwiftUI

struct BankHistory: View {
  @Environment(BankViewModel.self) private var model
  @State var filter: Int?
  @State private var category = "Все"
  @State private var query = ""
  @State private var today = false
  @State private var selected: BankEntry?
  var body: some View {
    let rows = model.entries.filter { entry in
      (filter == nil || entry.account == filter)
        && (category == "Все" || category == entry.category)
        && (query.isEmpty || entry.title.localizedCaseInsensitiveContains(query))
        && (!today || Calendar.current.isDateInToday(entry.date))
    }
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        BankCarousel {
          Button(today ? "Сегодня" : "Весь период") { today.toggle() }
          Picker("Категории", selection: $category) {
            ForEach(["Все"] + Set(model.entries.map(\.category)).sorted(), id: \.self) { Text($0) }
          }
          Picker("Счета", selection: $filter) {
            Text("Все счета").tag(Int?.none)
            ForEach(model.accounts) { Text($0.name).tag(Optional($0.id)) }
          }
        }.buttonStyle(.bordered)
        HStack {
          ForEach([false, true], id: \.self) { income in
            let amounts = rows.filter { ($0.amount > 0) == income }.map { abs($0.amount) }
            BankPanel {
              Text(income ? "Доходы" : "Траты")
              Text(amounts.reduce(0, +).rubles).font(.headline)
              BankMeter(values: amounts.map(Double.init))
            }
          }
        }
        BankCarousel {
          ForEach(["Рассрочка", "Налоговый вычет"], id: \.self) { title in
            BankOffer(title: title, height: 80).frame(width: 210)
          }
        }
        if rows.isEmpty { ContentUnavailableView.search(text: query) }
        ForEach(rows) { item in
          Button {
            selected = item
          } label: {
            HStack {
              Image(
                systemName: item.amount > 0
                  ? "arrow.down.left.circle.fill" : "arrow.up.right.circle.fill"
              ).font(.title).foregroundStyle(.teal)
              VStack(alignment: .leading) {
                Text(item.title).font(.headline)
                Text(item.date, style: .date).font(.caption).foregroundStyle(.secondary)
              }
              Spacer()
              Text(item.amount.rubles).foregroundStyle(item.amount > 0 ? Color.green : .primary)
            }.padding(.vertical, 6)
          }.buttonStyle(.plain)
        }
      }.padding()
    }.navigationTitle("Операции").searchable(text: $query)
      .sheet(item: $selected) { item in
        BankPanel {
          Text(item.title).font(.title.bold())
          Text(item.amount.rubles)
          Text(item.category)
          Text(model.accounts[item.account].name)
          Text(item.date, style: .date)
        }.padding().presentationDetents([.medium])
      }
  }
}
#Preview("Светлая") { NavigationStack { BankHistory() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankHistory() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
