import SwiftUI

/// Вкладка «Витрина»: продукты банка карточками.
struct BankShowcaseView: View {
  // MARK: - Private Properties

  @State private var model = ShowcaseViewModel()

  // MARK: - Body

  var body: some View {
    BankCollapsingScrollView(
      threshold: BankStyle.Size.heroShowcase,
      background: BankStyle.Colors.page,
      statusBarFill: BankStyle.Colors.showcaseHero[1]
    ) {
      VStack(spacing: .zero) {
        BankShowcaseHeroView(service: model.gift) {
          model.isSearchPresented = true
        } onSelect: {
          model.isGiftPresented = true
        }
        content
      }
    } bar: {
      BankNavigationBarView(title: "Витрина") {
        searchButton
      }
    }
    .bankServiceDestinations()
    .navigationDestination(isPresented: $model.isSearchPresented) {
      BankServiceCatalogView(title: "Поиск", services: model.catalog)
    }
    .sheet(isPresented: $model.isGiftPresented) {
      NavigationStack {
        BankServiceView(service: model.gift)
      }
      .presentationDragIndicator(.visible)
    }
  }

  // MARK: - UI Components

  private var content: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.medium) {
      servicesPanel
        .padding(.top, -BankStyle.CornerRadius.sheet - BankStyle.Spacing.medium)
      ForEach(model.rows) { row in
        HStack(spacing: BankStyle.Spacing.medium) {
          ForEach(row.items) { service in
            BankServiceLinkView(service: service) {
              BankFeatureCardView(
                title: service.title,
                subtitle: service.subtitle,
                symbol: service.icon,
                height: row.height
              )
            }
          }
        }
      }
      moreSection
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.page)
  }

  private var searchButton: some View {
    Button("Поиск", systemImage: "magnifyingglass") { model.isSearchPresented = true }
      .labelStyle(.iconOnly)
      .font(.title3)
      .foregroundStyle(BankStyle.Colors.accent)
  }

  private var servicesPanel: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.small) {
      ForEach(model.services) { service in
        BankServiceLinkView(service: service) {
          BankIconLabelView(title: service.title, icon: service.icon)
        }
        .frame(maxWidth: .infinity)
      }
      NavigationLink {
        BankServiceCatalogView(title: model.allServicesShortcut.title, services: model.catalog)
      } label: {
        BankIconLabelView(title: model.allServicesShortcut.title, icon: model.allServicesShortcut.icon)
      }
      .buttonStyle(.plain)
      .frame(maxWidth: .infinity)
    }
    .padding(.horizontal, BankStyle.Spacing.small)
    .padding(.vertical, BankStyle.Spacing.page)
    .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
    .shadow(
      color: BankStyle.Shadows.color,
      radius: BankStyle.Shadows.radius,
      y: BankStyle.Shadows.offset
    )
  }

  private var moreSection: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.medium) {
      Text("Ещё")
        .font(BankStyle.Typography.pageTitle)
        .accessibilityAddTraits(.isHeader)
        .padding(.top, BankStyle.Spacing.page)
      BankCarouselView(spacing: BankStyle.Spacing.small) {
        ForEach(model.moreServices) { service in
          BankServiceLinkView(service: service) {
            BankShowcaseMoreCardView(service: service)
          }
        }
      }
      .bankBleed(BankStyle.Spacing.page)
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankShowcaseView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankShowcaseView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
