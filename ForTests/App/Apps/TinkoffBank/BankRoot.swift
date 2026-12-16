import SwiftUI

struct BankRoot: View {
  @State private var model = BankViewModel()
  var body: some View {
    TabView {
      SwiftUI.Tab("Главная", systemImage: "shield.lefthalf.filled") { NavigationStack { BankHome() } }
      SwiftUI.Tab("Платежи", systemImage: "circle.hexagongrid.fill") { NavigationStack { BankPayments() } }
      SwiftUI.Tab("Город", systemImage: "diamond.fill") {
        NavigationStack { ScrollView { BankExplore() }.navigationTitle("Город") }
      }
      SwiftUI.Tab("Чат", systemImage: "bubble.left.fill") { NavigationStack { BankChat() } }.badge(
        model.unread)
      SwiftUI.Tab("Витрина", systemImage: "square.grid.2x2.fill") {
        NavigationStack { ScrollView { BankExplore(shop: true) }.navigationTitle("Витрина") }
      }
    }
    .sheet(item: $model.sheet) { sheet in
      Group {
        switch sheet {
        case .deposit:
          BankDeposit().presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
        case .transfer: BankTransfer()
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
  }
  private var noticeVisible: Binding<Bool> {
    Binding(get: { model.notice != nil }, set: { if !$0 { model.notice = nil } })
  }
}
#Preview { BankRoot() }
#Preview("Ночь") { BankRoot().preferredColorScheme(.dark) }
