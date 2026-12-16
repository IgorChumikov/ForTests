import SwiftUI

struct BankOffers: View {
  @Environment(BankViewModel.self) private var model
  var body: some View {
    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
      ForEach(["Взять деньги", "Копить", "Инвестиции", "Выпустить карту"], id: \.self) { title in
        BankOffer(title: title, icon: "creditcard.fill", color: .teal, height: 110)
      }
    }
    Text("Дом").font(.title.bold())
    BankOffer(title: "Мой дом · Добавить платежи", icon: "sofa.fill", color: .orange)
    Text("Путешествия").font(.title.bold())
    BankExplore()
    Text("Шопинг").font(.title.bold())
    BankExplore(shop: true)
  }
}
#Preview("Светлая") { NavigationStack { BankOffers() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankOffers() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
