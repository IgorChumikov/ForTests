import SwiftUI

/// Вкладка «Город»: кэшбэк-категории, подборки товаров и доставка из магазинов.
struct BankCity: View {
  @State private var model = CityViewModel()
  @State private var selectedProduct: BankProduct?
  @State private var showsPrize = false
  var body: some View {
    BankScrollScreen(
      threshold: BankStyle.Size.heroCity, statusBarFill: BankStyle.Colors.cityHero[0]
    ) {
      VStack(spacing: 0) {
        BankCityHero(city: $model.city, cities: model.cities, coins: model.coins) {
          showsPrize = true
        }
        promoCodes
        content
          .background(
            BankStyle.Colors.canvas,
            in: .rect(
              topLeadingRadius: BankStyle.CornerRadius.sheet,
              topTrailingRadius: BankStyle.CornerRadius.sheet))
      }
      .background(alignment: .top) {
        BankStyle.Colors.cityHero[1].frame(height: BankStyle.Size.heroCity * 1.5)
      }
    } bar: {
      searchBar
    }
    .bankServiceDestinations()
    .sheet(item: $selectedProduct) { BankProductDetail(product: $0) }
    .sheet(isPresented: $showsPrize) {
      NavigationStack { BankServiceScreen(service: model.prize) }
        .presentationDragIndicator(.visible)
    }
  }

  private var promoCodes: some View {
    BankServiceLink(service: model.promoCodes) {
      HStack(spacing: BankStyle.Spacing.tiny) {
        Text(model.promoCodes.title)
        Image(systemName: "chevron.right")
      }
      .font(BankStyle.Typography.label.weight(.semibold)).foregroundStyle(.white)
      .frame(maxWidth: .infinity, minHeight: BankStyle.Size.navigationBar)
      .contentShape(.rect)
    }
    .background(.black.opacity(0.35))
    .padding(.bottom, -BankStyle.CornerRadius.sheet)
    .padding(.bottom, BankStyle.Spacing.small)
  }

  private var searchBar: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      BankSearchField(text: $model.query)
      BankServiceLink(service: model.orders) {
        Label(model.orders.title, systemImage: "bag.fill")
          .font(BankStyle.Typography.body.weight(.semibold)).foregroundStyle(.white)
          .padding(.horizontal, BankStyle.Spacing.medium)
          .frame(minHeight: BankStyle.Spacing.avatar)
          .background(BankStyle.Colors.accent, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
      }
    }
  }

  private var content: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      searchBar
      if model.query.isEmpty {
        categoryGrid
        BankCarousel(spacing: BankStyle.Spacing.small, alignment: .top) {
          ForEach(model.quickLinks) { service in
            BankServiceLink(service: service) {
              BankIconLabel(
                title: service.title, icon: service.icon, tint: service.tint,
                fill: service.tint.opacity(0.15))
            }
          }
        }
        .padding(.horizontal, -BankStyle.Spacing.page)
        .contentMargins(.horizontal, BankStyle.Spacing.page, for: .scrollContent)
        shoppingPanel
        groceryPanel
        BankServiceLink(service: model.lottery) {
          BankFeatureCard(
            title: model.lottery.title, symbol: "banknote.fill",
            symbolColors: (BankStyle.Colors.brand, .white),
            fill: AnyShapeStyle(
              LinearGradient(colors: BankStyle.Colors.cityHero, startPoint: .top, endPoint: .bottom)),
            foreground: .white, height: BankStyle.Size.featureRegular, showsPedestal: false)
        }
      } else {
        searchResults
      }
    }
    .padding(BankStyle.Spacing.page)
  }

  private var categoryGrid: some View {
    let spacing = BankStyle.Spacing.small
    return HStack(spacing: spacing) {
      BankServiceLink(service: model.featured.service) {
        categoryCard(model.featured, height: BankStyle.Size.category * 2 + spacing)
      }
      VStack(spacing: spacing) {
        ForEach(model.categories) { category in
          BankServiceLink(service: category.service) {
            categoryCard(category, height: BankStyle.Size.category)
          }
        }
      }
    }
  }

  private func categoryCard(_ category: BankCategory, height: CGFloat) -> some View {
    BankFeatureCard(
      title: category.service.title, symbol: category.service.icon,
      symbolColors: (category.service.tint, category.service.tint.opacity(0.5)),
      fill: AnyShapeStyle(category.fill), cashback: category.cashback, height: height,
      showsPedestal: false)
  }

  private var shoppingPanel: some View {
    BankPanel {
      BankSectionHeader("Новогодние скидки в Шопинге", overline: "Шопинг")
      BankCarousel(spacing: BankStyle.Spacing.medium, alignment: .top) {
        ForEach(model.shopping) { product in
          Button { selectedProduct = product } label: { BankProductCard(product: product) }
            .buttonStyle(.plain)
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
    }
  }

  private var groceryPanel: some View {
    BankPanel {
      BankSectionHeader("Доставка из магазинов", overline: "Супермаркеты")
      BankCarousel(spacing: BankStyle.Spacing.medium) {
        ForEach(model.stores) { store in
          BankServiceLink(
            service: BankService(title: store.name, icon: "cart.fill", tint: store.color)
          ) {
            BankStoreBadge(store: store)
          }
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
      BankServiceLink(service: model.delivery) {
        HStack {
          VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
            Text(model.delivery.title).font(BankStyle.Typography.cardTitle)
            Text(model.delivery.subtitle ?? "").font(BankStyle.Typography.label)
              .foregroundStyle(.secondary)
          }
          Spacer()
          BankIllustration(
            symbol: "takeoutbag.and.cup.and.straw.fill", primary: .brown,
            secondary: BankStyle.Colors.decorOrange, size: BankStyle.Spacing.thumbnail,
            showsPedestal: false)
        }
        .padding(BankStyle.Spacing.inset)
        .background(
          BankStyle.Colors.positive.opacity(0.12),
          in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
      }
      BankCarousel(spacing: BankStyle.Spacing.small, alignment: .top) {
        ForEach(model.groceries) { product in
          Button { selectedProduct = product } label: {
            BankProductCard(product: product, width: BankStyle.Size.productSmall)
          }.buttonStyle(.plain)
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
    }
  }

  private var searchResults: some View {
    BankPanel {
      if model.searchResults.isEmpty {
        ContentUnavailableView.search(text: model.query)
      } else {
        ForEach(model.searchResults) { service in
          BankServiceLink(service: service) {
            Label(service.title, systemImage: service.icon).font(BankStyle.Typography.body)
              .frame(maxWidth: .infinity, alignment: .leading).contentShape(.rect)
          }
        }
      }
    }
  }
}

#Preview("Светлая") { NavigationStack { BankCity() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankCity() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
