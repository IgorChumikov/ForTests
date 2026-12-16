import SwiftUI

struct BankExplore: View {
  @Environment(BankViewModel.self) private var model
  var shop = false
  @State private var category = "Все"
  var body: some View {

    VStack(alignment: .leading, spacing: 16) {
      BankOffer(
        title: shop ? "Зимние скидки" : "До 10% за путешествия",
        icon: shop ? "bag.fill" : "airplane", color: shop ? .purple : .cyan, height: 208)
      if shop {
        BankCarousel {
          ForEach(["Все", "Техника", "Красота", "Дом", "Одежда"], id: \.self) { name in
            Button(name) { category = name }.buttonStyle(.bordered).tint(
              category == name ? .indigo : .secondary)
          }
        }
      }
      Text(shop ? "Популярные товары" : "Популярные маршруты").font(BankStyle.Typography.heading)
      BankCarousel {
        ForEach(
          shop ? products : ["Поезд в Петербург · 776 ₽", "Туры на поезде", "Казань · 1 800 ₽"],
          id: \.self
        ) { name in
          BankOffer(
            title: name, icon: shop ? "bag" : "tram.fill", color: shop ? .pink : .blue,
            height: 210
          ).frame(width: 180)
        }
      }
      if !model.favorites.isEmpty {
        Text("Избранное").font(.headline)
        ForEach(model.favorites.sorted(), id: \.self) { title in
          Button(title) { model.favorites.remove(title) }
        }
      }
    }.padding(.horizontal, 16)

  }
  var products: [String] {
    ["Техника · Консоль", "Красота · Крем", "Дом · Лампа", "Одежда · Свитер"].filter {
      category == "Все" || $0.hasPrefix(category)
    }
  }
}
#Preview("Светлая") { NavigationStack { BankExplore() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankExplore() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
