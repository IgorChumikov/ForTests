import SwiftUI

struct BankTransfer: View {
  @Environment(BankViewModel.self) private var model
  @Environment(\.dismiss) private var dismiss
  @FocusState private var focused: Bool
  @State private var query = ""
  @State private var amount = 100
  @State private var recipient: String?
  init(recipient: String? = nil) { _recipient = State(initialValue: recipient) }
  let contacts = ["Себе", "Оля", "Анна", "Дмитрий", "Виктор", "Татьяна", "Мария"]
  var body: some View {
    NavigationStack {
      List {
        if let recipient {
          Text(recipient).font(.headline)
          Text(model.account.name + " · " + model.account.balance.rubles)
          TextField("Сумма", value: $amount, format: .number).keyboardType(.numberPad)
          Button("Перевести " + amount.rubles) {
            model.move(amount: amount, source: model.selected, recipient: recipient)
          }
          Button("Сменить получателя") { self.recipient = nil }
        } else {
          HStack {
            Text("+7")
            TextField("Номер или имя", text: $query).focused($focused)
          }
          if query.filter(\.isNumber).count >= 10 { Button(query) { recipient = query } }
          ForEach(contacts.indices, id: \.self) { index in
            let phone = "000 000 00 0\(index)"
            if query.isEmpty || contacts[index].localizedCaseInsensitiveContains(query)
              || phone.filter(\.isNumber).contains(query)
            {
              Button {
                recipient = contacts[index]
              } label: {
                HStack {
                  Image(systemName: "person.circle.fill").font(.largeTitle)
                  VStack(alignment: .leading) {
                    Text(contacts[index])
                    Text("+7 " + phone).foregroundStyle(.secondary).font(.caption)
                  }
                }
              }
            }
          }
        }
      }.listStyle(.plain).navigationTitle("Кому перевести").navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Закрыть") { dismiss() } } }
        .onAppear { focused = true }
    }
  }
}
#Preview("Светлая") { NavigationStack { BankTransfer() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankTransfer() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
