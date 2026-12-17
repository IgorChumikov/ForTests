import SwiftUI

/// Нижняя часть главного экрана: продукты банка, «Дом», путешествия и шопинг.
struct BankOffersView: View {
  // MARK: - Constants

  private enum Constants {
    static let shortTile: CGFloat = 76
    static let tallTile: CGFloat = 112
    static let sectionTopPadding: CGFloat = 24
  }

  // MARK: - Body

  var body: some View {
    products
    sectionTitle("Дом")
    BankMyHomeCardView()
    sectionTitle("Путешествия")
    BankExploreView(kind: .travel)
      .padding(.horizontal, -BankStyle.Spacing.page)
    sectionTitle("Шопинг")
    BankExploreView(kind: .shopping)
      .padding(.horizontal, -BankStyle.Spacing.page)
  }

  // MARK: - UI Components

  /// Две колонки разной высоты, как кирпичная кладка.
  private var products: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.page) {
      VStack(spacing: BankStyle.Spacing.page) {
        BankProductTileView(
          title: String(localized: "Взять деньги"),
          symbol: "rublesign.circle.fill",
          primary: .white,
          secondary: BankStyle.Colors.brand,
          height: Constants.shortTile
        )
        BankProductTileView(
          title: String(localized: "Инвестиции от 5 ₽"),
          symbol: "chart.bar.fill",
          height: Constants.tallTile
        )
      }
      VStack(spacing: BankStyle.Spacing.page) {
        BankProductTileView(
          title: String(localized: "Копить"),
          symbol: "lock.fill",
          primary: BankStyle.Colors.illustrationGray,
          height: Constants.tallTile
        )
        BankProductTileView(
          title: String(localized: "Выпустить карту"),
          symbol: "creditcard.fill",
          primary: BankStyle.Colors.illustrationGray,
          height: Constants.shortTile
        )
      }
    }
  }

  // MARK: - Private Methods

  private func sectionTitle(_ title: LocalizedStringKey) -> some View {
    Text(title)
      .font(.largeTitle.bold())
      .frame(maxWidth: .infinity)
      .padding(.top, Constants.sectionTopPadding)
      .accessibilityAddTraits(.isHeader)
  }
}

#Preview("Светлая") {
  NavigationStack {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.headerTop) { BankOffersView() }
        .padding()
    }
    .background(BankStyle.Colors.canvas)
  }
  .environment(BankViewModel())
}
