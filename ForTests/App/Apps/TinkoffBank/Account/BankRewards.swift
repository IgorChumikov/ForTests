import SwiftUI

struct BankRewards: View {
  @Environment(BankViewModel.self) private var model
  @State private var query = ""
  @State private var category = "Все"
  @State private var claimed = false
  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        BankCarousel {
          ForEach(["Все", "Еда", "Путешествия", "Авто", "Красота"], id: \.self) { name in
            Button(name) { category = name }.buttonStyle(.bordered).tint(
              category == name ? .indigo : .secondary)
          }
        }
        BankPanel {
          Text("Получайте больше выгоды").font(.headline)
          let offers = ["Еда · 5%", "Авто · 7%", "Путешествия · 10%", "Красота · 3%"].filter {
            (category == "Все" || $0.hasPrefix(category))
              && (query.isEmpty || $0.localizedCaseInsensitiveContains(query))
          }
          if offers.isEmpty { Text("Нет предложений") }
          BankCarousel {
            ForEach(offers, id: \.self) { name in BankOffer(title: name).frame(width: 145) }
          }
        }
        BankPanel(fill: .mint.opacity(0.16)) {
          Text("Кэшбэк дня").font(.title2.bold())
          ProgressView(value: claimed ? 0.4 : 0.2)
          Button(claimed ? "До завтра!" : "Получить бонус") {
            claimed = true
            model.accounts[model.cashbackAccount].bonus += 1
          }.disabled(claimed)
        }
        BankOffer(title: "Карты и клубы", icon: "person.2.fill", color: .teal)
        Text("Приглашайте друзей").font(.headline)
        ShareLink(item: "Попробуйте демо банка") {
          Label("Поделиться", systemImage: "square.and.arrow.up")
        }
      }.padding()
    }.navigationTitle("Кэшбэк и бонусы").searchable(text: $query)
  }
}
#Preview("Светлая") { NavigationStack { BankRewards() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankRewards() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
