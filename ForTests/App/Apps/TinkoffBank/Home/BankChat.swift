import SwiftUI

struct BankChat: View {
  @Environment(BankViewModel.self) private var model
  @State private var draft = ""
  @State private var messages: [String] = []
  var body: some View {
    List {
      Text("Демо-чат поддержки").foregroundStyle(.secondary)
      ForEach(messages.indices, id: \.self) { index in
        Text(messages[index]).frame(maxWidth: .infinity, alignment: .trailing)
      }
    }
    .safeAreaInset(edge: .bottom) {
      HStack {
        TextField("Сообщение", text: $draft).textFieldStyle(.roundedBorder)
        Button("Отправить") {
          messages.append(draft)
          draft = ""
        }.disabled(draft.isEmpty)
      }.padding()
    }.navigationTitle("Чат").onAppear { model.unread = 0 }
  }
}
#Preview("Светлая") { NavigationStack { BankChat() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankChat() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
