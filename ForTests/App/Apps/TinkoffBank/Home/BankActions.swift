import SwiftUI

struct BankActions: View {
  @Environment(BankViewModel.self) private var model
  var accountIndex = 0
  var body: some View {
    HStack(alignment: .top) {
      BankTile(title: "Перевести", icon: BankStyle.Icons.transfer) { open(.transfer) }
      BankTile(title: "Пополнить", icon: BankStyle.Icons.topUp) { open(.deposit) }
      BankTile(title: "Сканер QR", icon: BankStyle.Icons.scan) { open(.scan) }
      BankTile(title: "Оплатить", icon: BankStyle.Icons.pay) { open(.pay) }
    }
  }
  func open(_ sheet: BankSheet) {
    model.selected = accountIndex
    model.sheet = sheet
  }
}
#Preview("Светлая") { NavigationStack { BankActions() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankActions() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
