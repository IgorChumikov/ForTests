import SwiftUI

/// Четыре быстрых действия для счёта: перевод, пополнение, QR-код и оплата телефоном.
struct BankActionsView: View {
  // MARK: - Public Properties

  var accountID = 0

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  var body: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.small) {
      BankTileView(title: String(localized: "Перевести\nпо телефону"), icon: BankStyle.Icons.transfer) {
        bank.open(.transfer(recipient: nil), forAccountID: accountID)
      }
      BankTileView(title: bank.depositButtonTitle(forAccountID: accountID), icon: BankStyle.Icons.topUp) {
        bank.open(.deposit, forAccountID: accountID)
      }
      BankTileView(title: String(localized: "Сканировать\nQR-код"), icon: BankStyle.Icons.scan) {
        bank.open(.scan, forAccountID: accountID)
      }
      BankTileView(title: String(localized: "Оплатить\nайфоном"), icon: BankStyle.Icons.pay) {
        bank.open(.pay, forAccountID: accountID)
      }
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankActionsView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankActionsView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
