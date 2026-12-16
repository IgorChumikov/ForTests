import SwiftUI

/// Панель «Новогодние скидки в Шопинге» с лентой товаров.
struct BankCityShoppingView: View {
  // MARK: - Public Properties

  let products: [BankProduct]
  let onSelect: (BankProduct) -> Void

  // MARK: - Body

  var body: some View {
    BankPanelView {
      BankSectionHeaderView(
        String(localized: "Новогодние скидки в Шопинге"),
        overline: String(localized: "Шопинг")
      )
      BankCarouselView(spacing: BankStyle.Spacing.medium, alignment: .top) {
        ForEach(products) { product in
          Button {
            onSelect(product)
          } label: {
            BankProductCardView(product: product)
          }
          .buttonStyle(.plain)
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }
}

#Preview {
  BankCityShoppingView(products: CityViewModel.sampleShoppingProducts) { _ in }
    .padding()
    .background(BankStyle.Colors.canvas)
}
