import SwiftUI

/// Сетка категорий кэшбэка: крупная карточка слева и две компактные справа.
struct BankCityCategoriesView: View {
  // MARK: - Constants

  private enum Constants {
    static let secondarySymbolOpacity = 0.5
  }

  // MARK: - Public Properties

  let featured: BankCategory
  let categories: [BankCategory]

  // MARK: - Private Properties

  private let spacing = BankStyle.Spacing.small

  // MARK: - Body

  var body: some View {
    HStack(spacing: spacing) {
      BankServiceLinkView(service: featured.service) {
        card(for: featured, height: BankStyle.Size.category * 2 + spacing)
      }
      VStack(spacing: spacing) {
        ForEach(categories) { category in
          BankServiceLinkView(service: category.service) {
            card(for: category, height: BankStyle.Size.category)
          }
        }
      }
    }
  }

  // MARK: - Private Methods

  private func card(for category: BankCategory, height: CGFloat) -> some View {
    BankFeatureCardView(
      title: category.service.title,
      symbol: category.service.icon,
      symbolColors: (category.service.tint, category.service.tint.opacity(Constants.secondarySymbolOpacity)),
      fill: AnyShapeStyle(category.fill),
      cashback: category.cashback,
      height: height,
      showsPedestal: false
    )
  }
}

#Preview {
  NavigationStack {
    BankCityCategoriesView(
      featured: CityViewModel.sampleFeaturedCategory,
      categories: CityViewModel.sampleCategories
    )
    .padding()
  }
  .environment(BankViewModel())
}
