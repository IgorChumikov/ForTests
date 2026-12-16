import SwiftUI

struct BankPayments: View {
  @Environment(BankViewModel.self) private var model
  var body: some View {
    ScrollView {
      VStack {
        BankActions()
        BankDeposit()
      }.padding()
    }.navigationTitle("Платежи")
  }
}
#Preview("Светлая") { NavigationStack { BankPayments() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankPayments() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
