import SwiftUI

/// Экран «Кэшбэк и бонусы»: поиск, категории, предложения, кэшбэк дня, клубы и популярные бренды.
struct BankRewardsView: View {
  // MARK: - Constants

  private enum Constants {
    static let allCategoriesIcon = "crown.fill"
    static let brandColumns = 4
    static let collapsedBrandCount = 4
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var model = RewardsViewModel()
  @State private var isBrandListExpanded = false

  private var visibleBrands: [BankBrand] {
    isBrandListExpanded ? model.brands : Array(model.brands.prefix(Constants.collapsedBrandCount))
  }

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
        BankSearchFieldView(text: $model.query)
        categories
        if !model.offers.isEmpty {
          offersPanel
        }
        BankDailyCashbackView(
          marks: model.dailyMarks,
          streakLength: model.streakLength,
          visitedDays: model.visitedDays(isTodayClaimed: bank.isDailyBonusClaimed),
          isClaimed: bank.isDailyBonusClaimed,
          onClaim: bank.claimDailyBonus
        )
        clubsPanel
        brandsPanel
        invitePanel
      }
      .padding(.horizontal, BankStyle.Spacing.page)
      .padding(.bottom, BankStyle.Spacing.page)
    }
    .background(BankStyle.Colors.page)
    .navigationTitle("Кэшбэк и бонусы")
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
  }

  // MARK: - UI Components

  private var categories: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small, alignment: .top) {
      Button {
        model.selectedCategory = nil
      } label: {
        BankRewardCategoryView(
          title: String(localized: "Новые"),
          icon: Constants.allCategoriesIcon,
          isSelected: model.selectedCategory == nil
        )
      }
      ForEach(model.categories) { category in
        Button {
          model.toggleCategory(category.title)
        } label: {
          BankRewardCategoryView(
            title: category.title,
            icon: category.icon,
            isSelected: model.selectedCategory == category.title
          )
        }
      }
    }
    .buttonStyle(.plain)
    .bankBleed(BankStyle.Spacing.page)
  }

  private var offersPanel: some View {
    BankPanelView {
      Text("Получайте больше выгоды")
        .font(BankStyle.Typography.heading)
      BankCarouselView {
        ForEach(model.offers) { offer in
          BankRewardOfferCardView(offer: offer)
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }

  private var clubsPanel: some View {
    BankPanelView {
      Text("Карты и клубы")
        .font(BankStyle.Typography.heading)
      HStack(spacing: BankStyle.Spacing.page) {
        BankMarkStackView(marks: model.clubMarks)
        Text("Бонусы и кэшбэк за покупки")
          .font(BankStyle.Typography.body)
      }
    }
  }

  private var brandsPanel: some View {
    BankPanelView {
      HStack(spacing: BankStyle.Spacing.small) {
        Text("Популярные бренды")
          .font(BankStyle.Typography.heading)
        Spacer(minLength: .zero)
        if model.brands.count > Constants.collapsedBrandCount {
          Button(isBrandListExpanded ? "Свернуть" : "Все") {
            withAnimation(BankStyle.Motion.expand) { isBrandListExpanded.toggle() }
          }
          .font(BankStyle.Typography.body)
        }
      }
      if visibleBrands.isEmpty {
        Text("Ничего не нашлось")
          .font(BankStyle.Typography.body)
          .foregroundStyle(.secondary)
      }
      LazyVGrid(
        columns: Array(repeating: GridItem(.flexible(), alignment: .top), count: Constants.brandColumns),
        spacing: BankStyle.Spacing.page
      ) {
        ForEach(visibleBrands) { BankBrandView(brand: $0) }
      }
    }
  }

  private var invitePanel: some View {
    BankPanelView {
      Text("Приглашайте друзей")
        .font(BankStyle.Typography.heading)
      ShareLink(item: String(localized: "Попробуйте демо банка")) {
        Label("Поделиться", systemImage: "square.and.arrow.up")
          .font(BankStyle.Typography.body)
      }
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankRewardsView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankRewardsView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
