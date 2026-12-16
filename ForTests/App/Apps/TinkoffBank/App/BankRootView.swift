import SwiftUI

struct BankRoot: View {
  @State private var model = BankViewModel()
  var body: some View {
    TabView {
      SwiftUI.Tab("Главная", systemImage: "shield.lefthalf.filled") { NavigationStack { BankHome() } }
      SwiftUI.Tab("Платежи", systemImage: "circle.hexagongrid.fill") { NavigationStack { BankPayments() } }
      SwiftUI.Tab("Город", systemImage: "diamond.fill") { NavigationStack { BankCity() } }
      SwiftUI.Tab("Чат", systemImage: "bubble.left.fill") { NavigationStack { BankChat() } }.badge(
        model.unread)
      SwiftUI.Tab("Витрина", systemImage: "square.grid.2x2.fill") {
        NavigationStack { BankShowcase() }
      }
    }
    .sheet(item: $model.sheet, onDismiss: { model.transferRecipient = nil }) { sheet in
      Group {
        switch sheet {
        case .deposit:
          BankDeposit().presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
        case .transfer: BankTransfer(recipient: model.transferRecipient)
        case .scan: BankTerminal(scan: true)
        case .pay: BankTerminal()
        }
      }
      .alert("Демо", isPresented: noticeVisible) {
        Button("Закрыть") { model.notice = nil }
      } message: {
        Text(model.notice ?? "")
      }
    }
    .alert("Демо", isPresented: noticeVisible) {
      Button("Закрыть") { model.notice = nil }
    } message: {
      Text(model.notice ?? "")
    }
    .environment(model).tint(BankStyle.Colors.accent)
    .environment(\.locale, Locale(identifier: "ru_RU"))
  }
  private var noticeVisible: Binding<Bool> {
    Binding(get: { model.notice != nil }, set: { if !$0 { model.notice = nil } })
  }
}
#Preview { BankRoot() }
#Preview("Ночь") { BankRoot().preferredColorScheme(.dark) }
