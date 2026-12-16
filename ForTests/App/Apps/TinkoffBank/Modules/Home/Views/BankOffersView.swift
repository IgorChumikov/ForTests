import SwiftUI

/// Нижняя часть главного экрана: продукты банка, «Дом», путешествия и шопинг.
struct BankOffersView: View {
  // MARK: - Constants

  private enum Constants {
    static let products = [
      String(localized: "Взять деньги"),
      String(localized: "Копить"),
      String(localized: "Инвестиции"),
      String(localized: "Выпустить карту"),
    ]
    static let productHeight: CGFloat = 110
    static let gridSpacing: CGFloat = 10
  }

  // MARK: - Private Properties

  private let columns = [GridItem(.flexible()), GridItem(.flexible())]

  // MARK: - Body

  var body: some View {
    LazyVGrid(columns: columns, spacing: Constants.gridSpacing) {
      ForEach(Constants.products, id: \.self) { title in
        BankOfferView(
          title: title,
          icon: "creditcard.fill",
          color: .teal,
          height: Constants.productHeight
        )
      }
    }
    sectionTitle("Дом")
    BankOfferView(title: String(localized: "Мой дом · Добавить платежи"), icon: "sofa.fill", color: .orange)
    sectionTitle("Путешествия")
    BankExploreView(kind: .travel)
    sectionTitle("Шопинг")
    BankExploreView(kind: .shopping)
  }

  // MARK: - Private Methods

  private func sectionTitle(_ title: LocalizedStringKey) -> some View {
    Text(title)
      .font(.title.bold())
  }
}

#Preview("Светлая") {
  NavigationStack {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.headerTop) { BankOffersView() }
    }
  }
  .environment(BankViewModel())
}
