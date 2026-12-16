import SwiftUI

struct BankRoot: View {
  @State private var model = BankViewModel()
  var body: some View {
    TabView {
      Tab("Главная", systemImage: "house.fill") { NavigationStack { BankHome() } }
      Tab("Платежи", systemImage: "arrow.left.arrow.right") { NavigationStack { BankPayments() } }
      Tab("Город", systemImage: "building.2.fill") {
        NavigationStack { ScrollView { BankExplore() }.navigationTitle("Город") }
      }
      Tab("Чат", systemImage: "message.fill") { NavigationStack { BankChat() } }
      Tab("Витрина", systemImage: "square.grid.2x2.fill") {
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
