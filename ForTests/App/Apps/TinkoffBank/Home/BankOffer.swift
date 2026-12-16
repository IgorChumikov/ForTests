import SwiftUI

struct BankOffer: View {
  @Environment(BankViewModel.self) private var model
  let title: String
  var icon = "gift.fill"
  var color = Color.indigo
  var height: CGFloat = 150
  @State private var showing = false
  var body: some View {
    BankBanner(title: title, icon: icon, color: color, height: height) { showing = true }
      .sheet(isPresented: $showing) {
        VStack(spacing: 20) {
          Image(systemName: icon).font(.largeTitle).foregroundStyle(color)
          Text(title).font(.title2.bold())
          Button(model.favorites.contains(title) ? "Убрать из избранного" : "В избранное") {
            if !model.favorites.insert(title).inserted { model.favorites.remove(title) }
            showing = false
          }.buttonStyle(.borderedProminent)
        }.presentationDetents([.medium]).presentationDragIndicator(.visible)
      }
  }
}
#Preview("Светлая") { NavigationStack { BankOffer(title: "Бонусы") }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankOffer(title: "Бонусы") }.environment(BankViewModel()).preferredColorScheme(
    .dark)
}
