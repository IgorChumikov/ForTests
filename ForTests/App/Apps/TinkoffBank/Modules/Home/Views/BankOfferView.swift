import SwiftUI

/// Баннер-предложение, который открывает лист с добавлением в избранное.
struct BankOfferView: View {
  // MARK: - Public Properties

  let title: String
  var icon = "gift.fill"
  var color = Color.indigo
  var height: CGFloat = 150

  // MARK: - Private Properties

  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    BankBannerView(title: title, icon: icon, color: color, height: height) {
      isDetailPresented = true
    }
    .bankFavoriteSheet(title: title, icon: icon, color: color, isPresented: $isDetailPresented)
  }
}

#Preview("Светлая") {
  NavigationStack { BankOfferView(title: "Бонусы") }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankOfferView(title: "Бонусы") }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
