import SwiftUI

/// Корневой экран: таб-бар из пяти вкладок, общие модальные листы и демо-алерты.
struct BankRootView: View {
  // MARK: - Constants

  private enum Constants {
    static let locale = Locale(identifier: "ru_RU")
  }

  // MARK: - Private Properties

  @State private var bank = BankViewModel()

  // MARK: - Body

  var body: some View {
    TabView {
      SwiftUI.Tab("Главная", systemImage: "shield.lefthalf.filled") {
        NavigationStack { BankHomeView() }
      }
      SwiftUI.Tab("Платежи", systemImage: "circle.hexagongrid.fill") {
        NavigationStack { BankPaymentsView() }
      }
      SwiftUI.Tab("Город", systemImage: "diamond.fill") {
        NavigationStack { BankCityView() }
      }
      SwiftUI.Tab("Чат", systemImage: "bubble.left.fill") {
        NavigationStack { BankChatView() }
      }
      .badge(bank.unreadMessageCount)
      SwiftUI.Tab("Витрина", systemImage: "square.grid.2x2.fill") {
        NavigationStack { BankShowcaseView() }
      }
    }
    .sheet(item: $bank.presentedSheet) { sheet in
      sheetContent(for: sheet)
        .bankAlert(title: bank.alertTitle, message: $bank.alertMessage)
    }
    .bankAlert(title: bank.alertTitle, message: $bank.alertMessage)
    .environment(bank)
    .tint(BankStyle.Colors.accent)
    .preferredColorScheme(bank.theme.colorScheme)
    .environment(\.locale, Constants.locale)
  }

  // MARK: - Private Methods

  @ViewBuilder
  private func sheetContent(for sheet: BankSheet) -> some View {
    switch sheet {
    case .transfer(let recipient):
      BankTransferView(recipient: recipient)
    case .deposit:
      BankDepositView()
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    case .scan:
      BankTerminalView(mode: .scan)
    case .pay:
      BankTerminalView(mode: .pay)
    case .card(let digits):
      BankCardDetailsView(digits: digits)
    }
  }
}

#Preview("Светлая") { BankRootView() }

#Preview("Тёмная") {
  BankRootView()
    .preferredColorScheme(.dark)
}
