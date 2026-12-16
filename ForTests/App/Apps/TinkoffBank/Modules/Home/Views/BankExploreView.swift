import SwiftUI

/// Подборка путешествий или покупок: баннер, категории и карусель предложений.
struct BankExploreView: View {
  // MARK: - Constants

  private enum Constants {
    static let bannerHeight: CGFloat = 208
    static let itemHeight: CGFloat = 210
    static let itemWidth: CGFloat = 180
    static let allCategoriesTitle = "Все"
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var model: ExploreViewModel

  // MARK: - Initialization

  init(kind: ExploreViewModel.Kind = .travel) {
    _model = State(initialValue: ExploreViewModel(kind: kind))
  }

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      BankOfferView(
        title: model.bannerTitle,
        icon: model.bannerIcon,
        color: model.bannerColor,
        height: Constants.bannerHeight
      )
      if model.kind == .shopping {
        categoryPicker
      }
      Text(model.sectionTitle)
        .font(BankStyle.Typography.heading)
      items
      if !bank.favorites.isEmpty {
        favorites
      }
    }
    .padding(.horizontal, BankStyle.Spacing.page)
  }

  // MARK: - UI Components

  private var categoryPicker: some View {
    BankCarouselView {
      categoryButton(title: Constants.allCategoriesTitle, category: nil)
      ForEach(model.categories, id: \.self) { category in
        categoryButton(title: category, category: category)
      }
    }
  }

  private var items: some View {
    BankCarouselView {
      ForEach(model.items, id: \.self) { title in
        BankOfferView(
          title: title,
          icon: model.itemIcon,
          color: model.itemColor,
          height: Constants.itemHeight
        )
        .frame(width: Constants.itemWidth)
      }
    }
  }

  private var favorites: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      Text("Избранное")
        .font(BankStyle.Typography.cardTitle)
      ForEach(bank.favorites.sorted(), id: \.self) { title in
        Button(title) { bank.toggleFavorite(title) }
      }
    }
  }

  // MARK: - Private Methods

  private func categoryButton(title: String, category: String?) -> some View {
    Button(title) { model.selectedCategory = category }
      .buttonStyle(.bordered)
      .tint(model.selectedCategory == category ? .indigo : .secondary)
  }
}

#Preview("Светлая") {
  NavigationStack { BankExploreView() }
    .environment(BankViewModel())
}

#Preview("Покупки") {
  NavigationStack { BankExploreView(kind: .shopping) }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
