import SwiftUI

/// Подборка путешествий или покупок: баннер, категории, карусель или сетка и избранное.
struct BankExploreView: View {
  // MARK: - Constants

  private enum Constants {
    static let categoryTile: CGFloat = 84
    static let categoryIconRatio: CGFloat = 0.45
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var model: ExploreViewModel
  private let columns = [
    GridItem(.flexible(), spacing: BankStyle.Spacing.page),
    GridItem(.flexible(), spacing: BankStyle.Spacing.page),
  ]

  // MARK: - Initialization

  init(kind: ExploreViewModel.Kind = .travel) {
    _model = State(initialValue: ExploreViewModel(kind: kind))
  }

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.headerTop) {
      BankExploreBannerView(banner: model.banner)
      switch model.kind {
      case .travel:
        travel
      case .shopping:
        shopping
      }
      if !bank.favorites.isEmpty {
        favorites
      }
    }
    .padding(.horizontal, BankStyle.Spacing.page)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var travel: some View {
    sectionHeader(model.sectionTitle)
    BankCarouselView(spacing: BankStyle.Spacing.medium) {
      ForEach(model.items) { BankExploreItemView(item: $0, style: .route) }
    }
    .bankBleed(BankStyle.Spacing.page)
    Button("В путешествие") {
      bank.alertMessage = String(localized: "Демо: раздел путешествий недоступен")
    }
    .buttonStyle(.bankPrimary)
  }

  @ViewBuilder
  private var shopping: some View {
    BankSectionHeaderView(title: String(localized: "Категории")) {
      Button("Все") { model.selectedCategory = nil }
    }
    BankCarouselView(spacing: BankStyle.Spacing.medium) {
      ForEach(model.categories) { categoryButton($0) }
    }
    .bankBleed(BankStyle.Spacing.page)
    sectionHeader(model.sectionTitle)
    LazyVGrid(columns: columns, spacing: BankStyle.Spacing.page) {
      ForEach(model.items) { BankExploreItemView(item: $0, style: .product) }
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

  private func sectionHeader(_ title: String) -> some View {
    Text(title)
      .font(.title2.bold())
      .accessibilityAddTraits(.isHeader)
  }

  private func categoryButton(_ category: ExploreViewModel.Category) -> some View {
    let isSelected = model.selectedCategory == category.title
    return Button {
      model.toggleCategory(category.title)
    } label: {
      VStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: category.symbol)
          .resizable()
          .scaledToFit()
          .foregroundStyle(BankStyle.Colors.accent.gradient)
          .frame(
            width: Constants.categoryTile * Constants.categoryIconRatio,
            height: Constants.categoryTile * Constants.categoryIconRatio
          )
          .frame(width: Constants.categoryTile, height: Constants.categoryTile)
          .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
          .overlay {
            RoundedRectangle(cornerRadius: BankStyle.CornerRadius.large)
              .stroke(isSelected ? BankStyle.Colors.accent : .clear, lineWidth: 2)
          }
        Text(category.title)
          .font(BankStyle.Typography.body)
          .foregroundStyle(.primary)
      }
    }
    .buttonStyle(.plain)
    .accessibilityAddTraits(isSelected ? .isSelected : [])
  }
}

#Preview("Путешествия") {
  NavigationStack {
    ScrollView { BankExploreView() }
      .background(BankStyle.Colors.canvas)
  }
  .environment(BankViewModel())
}

#Preview("Покупки") {
  NavigationStack {
    ScrollView { BankExploreView(kind: .shopping) }
      .background(BankStyle.Colors.canvas)
  }
  .environment(BankViewModel())
}
