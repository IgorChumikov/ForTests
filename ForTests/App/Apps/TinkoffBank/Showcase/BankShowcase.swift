import SwiftUI

/// Вкладка «Витрина»: продукты банка карточками.
struct BankShowcase: View {
  @State private var model = ShowcaseViewModel()
  var body: some View {
    BankScrollScreen(
      threshold: BankStyle.Size.heroShowcase, background: BankStyle.Colors.page,
      statusBarFill: BankStyle.Colors.showcaseHero[1]
    ) {
      VStack(spacing: 0) {
        BankShowcaseHero(service: model.gift) { openSearch() } onSelect: { model.showsGift = true }
        content
      }
    } bar: {
      BankNavigationBar(title: "Витрина") {
        Button("Поиск", systemImage: "magnifyingglass") { openSearch() }
          .labelStyle(.iconOnly).font(.title3).foregroundStyle(BankStyle.Colors.accent)
      }
    }
    .bankServiceDestinations()
    .navigationDestination(isPresented: $showsSearch) {
      BankServiceCatalog(title: "Поиск", services: model.catalog)
    }
    .sheet(isPresented: $model.showsGift) {
      NavigationStack { BankServiceScreen(service: model.gift) }
        .presentationDragIndicator(.visible)
    }
  }

  @State private var showsSearch = false
  private func openSearch() { showsSearch = true }

  private var content: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.medium) {
      servicesPanel
        .padding(.top, -BankStyle.CornerRadius.sheet - BankStyle.Spacing.medium)
      ForEach(model.rows) { row in
        HStack(spacing: BankStyle.Spacing.medium) {
          ForEach(row.items) { service in
            BankServiceLink(service: service) {
              BankFeatureCard(
                title: service.title, subtitle: service.subtitle, symbol: service.icon,
                height: row.height)
            }
          }
        }
      }
      Text("Ещё").font(BankStyle.Typography.pageTitle).accessibilityAddTraits(.isHeader)
        .padding(.top, BankStyle.Spacing.page)
      BankCarousel(spacing: BankStyle.Spacing.small) {
        ForEach(model.more) { service in
          BankServiceLink(service: service) { moreCard(service) }
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.page)
      .contentMargins(.horizontal, BankStyle.Spacing.page, for: .scrollContent)
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.page)
  }

  private var servicesPanel: some View {
    HStack(alignment: .top) {
      ForEach(model.services) { service in
        Group {
          if service == model.services.last {
            NavigationLink { BankServiceCatalog(title: "Все сервисы", services: model.catalog) }
              label: { BankIconLabel(title: service.title, icon: service.icon) }
          } else {
            BankServiceLink(service: service) {
              BankIconLabel(title: service.title, icon: service.icon)
            }
          }
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
      }
    }
    .padding(.horizontal, BankStyle.Spacing.small)
    .padding(.vertical, BankStyle.Spacing.page)
    .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
    .shadow(color: BankStyle.Shadows.color, radius: BankStyle.Shadows.radius, y: BankStyle.Shadows.offset)
  }

  private func moreCard(_ service: BankService) -> some View {
    let isBrand = service.tint == BankStyle.Colors.brand
    return VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      Text(service.title).font(BankStyle.Typography.cardTitle)
      Text(service.subtitle ?? "").font(BankStyle.Typography.label).opacity(0.75)
      Spacer(minLength: 0)
    }
    .foregroundStyle(isBrand ? Color.black : .white)
    .padding(BankStyle.Spacing.medium)
    .frame(width: BankStyle.Size.productLarge, height: BankStyle.Size.featureCompact, alignment: .topLeading)
    .background(
      LinearGradient(
        colors: isBrand ? [service.tint] : [BankStyle.Colors.decorOrange, service.tint],
        startPoint: .topLeading, endPoint: .bottomTrailing),
      in: .rect(cornerRadius: BankStyle.CornerRadius.large))
  }
}

#Preview("Светлая") { NavigationStack { BankShowcase() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankShowcase() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
