import SwiftUI

struct BankActions: View {
  @Environment(BankViewModel.self) private var model
  var accountIndex = 0
  var body: some View {
    HStack(alignment: .top) {
      BankTile(title: "Перевести\nпо телефону", icon: BankStyle.Icons.transfer) { open(.transfer) }
      BankTile(
        title: accountIndex == 0 && model.accounts[0].name == "Получка"
          ? "Пополнить\nПолучку" : "Пополнить\nсчёт", icon: BankStyle.Icons.topUp
      ) { open(.deposit) }
      BankTile(title: "Сканировать\nQR-код", icon: BankStyle.Icons.scan) { open(.scan) }
      BankTile(title: "Оплатить\nайфоном", icon: BankStyle.Icons.pay) { open(.pay) }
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
