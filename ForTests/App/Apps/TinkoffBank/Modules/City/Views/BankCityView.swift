import SwiftUI

/// Вкладка «Город»: кэшбэк-категории, подборки товаров и доставка из магазинов.
struct BankCityView: View {
  // MARK: - Constants

  private enum Constants {
    static let promoOverlayOpacity = 0.35
    /// Тёмная подложка под баннером, видна за скруглёнными углами контента.
    static let heroBackdropRatio: CGFloat = 1.5
    static let quickLinkFillOpacity = 0.15
  }

  // MARK: - Private Properties

  @State private var model = CityViewModel()
  @State private var selectedProduct: BankProduct?
  @State private var isPrizePresented = false

  // MARK: - Body

  var body: some View {
    BankCollapsingScrollView(
      threshold: BankStyle.Size.heroCity,
      statusBarFill: BankStyle.Colors.cityHero[0]
    ) {
      VStack(spacing: .zero) {
        BankCityHeroView(city: $model.city, cities: model.cities, coins: model.coins) {
          isPrizePresented = true
        }
        promoCodesLink
        content
          .background(
            BankStyle.Colors.canvas,
            in: .rect(
              topLeadingRadius: BankStyle.CornerRadius.sheet,
              topTrailingRadius: BankStyle.CornerRadius.sheet
            )
          )
      }
      .background(alignment: .top) {
        BankStyle.Colors.cityHero[1]
          .frame(height: BankStyle.Size.heroCity * Constants.heroBackdropRatio)
      }
    } bar: {
      searchBar
    }
    .bankServiceDestinations()
    .sheet(item: $selectedProduct) { product in
      BankProductDetailView(product: product)
    }
    .sheet(isPresented: $isPrizePresented) {
      NavigationStack {
        BankServiceView(service: model.prize)
      }
      .presentationDragIndicator(.visible)
    }
  }

  // MARK: - UI Components

  private var promoCodesLink: some View {
    BankServiceLinkView(service: model.promoCodes) {
      HStack(spacing: BankStyle.Spacing.tiny) {
        Text(model.promoCodes.title.bankTranslated)
        Image(systemName: "chevron.right")
          .accessibilityHidden(true)
      }
      .font(BankStyle.Typography.label.weight(.semibold))
      .foregroundStyle(.white)
      .frame(maxWidth: .infinity, minHeight: BankStyle.Size.navigationBar)
      // Нижнюю часть полосы перекрывают скруглённые углы контента.
      .padding(.bottom, BankStyle.CornerRadius.sheet)
      .contentShape(.rect)
    }
    .background(.black.opacity(Constants.promoOverlayOpacity))
    .padding(.bottom, BankStyle.Spacing.small - BankStyle.CornerRadius.sheet)
  }

  private var searchBar: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      BankSearchFieldView(text: $model.query)
      BankServiceLinkView(service: model.orders) {
        Label(model.orders.title.bankTranslated, systemImage: model.orders.icon)
          .font(BankStyle.Typography.body.weight(.semibold))
          .foregroundStyle(.white)
          .padding(.horizontal, BankStyle.Spacing.medium)
          .frame(minHeight: BankStyle.Size.avatar)
          .background(BankStyle.Colors.accent, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
      }
    }
  }

  private var content: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      searchBar
      if model.query.isEmpty {
        BankCityCategoriesView(featured: model.featuredCategory, categories: model.categories)
        quickLinks
        BankCityShoppingView(products: model.shoppingProducts) { selectedProduct = $0 }
        BankCityGroceryView(model: model) { selectedProduct = $0 }
        lotteryBanner
      } else {
        searchResults
      }
    }
    .padding(BankStyle.Spacing.page)
  }

  private var quickLinks: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small, alignment: .top) {
      ForEach(model.quickLinks) { service in
        BankServiceLinkView(service: service) {
          BankIconLabelView(
            title: service.title,
            icon: service.icon,
            tint: service.tint,
            fill: service.tint.opacity(Constants.quickLinkFillOpacity)
          )
        }
      }
    }
    .bankBleed(BankStyle.Spacing.page)
  }

  private var lotteryBanner: some View {
    BankServiceLinkView(service: model.lottery) {
      BankFeatureCardView(
        title: model.lottery.title,
        symbol: model.lottery.icon,
        symbolColors: (BankStyle.Colors.brand, .white),
        fill: AnyShapeStyle(
          LinearGradient(colors: BankStyle.Colors.cityHero, startPoint: .top, endPoint: .bottom)
        ),
        foreground: .white,
        showsPedestal: false
      )
    }
  }

  private var searchResults: some View {
    BankPanelView {
      if model.searchResults.isEmpty {
        ContentUnavailableView.search(text: model.query)
      } else {
        ForEach(model.searchResults) { service in
          BankServiceLinkView(service: service) {
            Label(service.title.bankTranslated, systemImage: service.icon)
              .font(BankStyle.Typography.body)
              .frame(maxWidth: .infinity, alignment: .leading)
              .contentShape(.rect)
          }
        }
      }
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankCityView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankCityView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
