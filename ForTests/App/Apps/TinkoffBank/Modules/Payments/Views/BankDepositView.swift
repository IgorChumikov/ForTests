import SwiftUI

struct BankDeposit: View {
  @Environment(BankViewModel.self) private var model
  @State private var source: Int?
  @State private var amount = 100
  @State private var expanded = false
  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      Text("Пополнить · " + model.account.name).font(.title2.bold())
      Picker("Откуда", selection: $source) {
        Text("Другой банк").tag(Int?.none)
        ForEach(model.accounts.filter { $0.id != model.selected && (expanded || $0.id < 2) }) {
          item in Text(item.name + " · " + item.balance.rubles).tag(Optional(item.id))
        }
      }.pickerStyle(.menu)
      Button(expanded ? "Скрыть счета" : "Все счета") {
        expanded.toggle()
        source = nil
      }
      TextField("Сумма", value: $amount, format: .number).keyboardType(.numberPad).textFieldStyle(
        .roundedBorder)
      Button("Пополнить на " + amount.rubles) {
        model.move(amount: amount, source: source, recipient: nil)
      }.buttonStyle(.borderedProminent)
      HStack {
        Button("По QR-коду") { model.sheet = .scan }
        ShareLink(item: "Демо-сбор · " + amount.rubles) { Text("Создать сбор") }
      }.buttonStyle(.bordered)
    }.padding()
  }
}
#Preview("Светлая") { NavigationStack { BankDeposit() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankDeposit() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
