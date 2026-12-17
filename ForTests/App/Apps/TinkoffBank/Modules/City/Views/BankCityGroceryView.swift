import SwiftUI

/// Панель «Доставка из магазинов»: знаки магазинов, промо доставки и лента продуктов.
struct BankCityGroceryView: View {
  // MARK: - Constants

  private enum Constants {
    static let promoFillOpacity = 0.12
    static let promoSymbol = "takeoutbag.and.cup.and.straw.fill"
  }

  // MARK: - Public Properties

  let model: CityViewModel
  let onSelect: (BankProduct) -> Void

  // MARK: - Body

  var body: some View {
    BankPanelView {
      BankSectionHeaderView(
        String(localized: "Доставка из магазинов"),
        overline: String(localized: "Супермаркеты")
      )
      stores
      deliveryPromo
      groceries
    }
  }

  // MARK: - UI Components

  private var stores: some View {
    BankCarouselView(spacing: BankStyle.Spacing.medium) {
      ForEach(model.stores) { store in
        BankServiceLinkView(service: model.service(for: store)) {
          BankStoreBadgeView(store: store)
        }
      }
    }
    .bankBleed(BankStyle.Spacing.inset)
  }

  private var deliveryPromo: some View {
    BankServiceLinkView(service: model.delivery) {
      HStack(spacing: BankStyle.Spacing.small) {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
          Text(model.delivery.title.bankTranslated)
            .font(BankStyle.Typography.cardTitle)
          if let subtitle = model.delivery.subtitle {
            Text(subtitle.bankTranslated)
              .font(BankStyle.Typography.label)
              .foregroundStyle(.secondary)
          }
        }
        Spacer(minLength: .zero)
        BankIllustrationView(
          symbol: Constants.promoSymbol,
          primary: .brown,
          secondary: BankStyle.Colors.decorOrange,
          size: BankStyle.Size.thumbnail,
          showsPedestal: false
        )
      }
      .padding(BankStyle.Spacing.inset)
      .background(
        BankStyle.Colors.positive.opacity(Constants.promoFillOpacity),
        in: .rect(cornerRadius: BankStyle.CornerRadius.tile)
      )
    }
  }

  private var groceries: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small, alignment: .top) {
      ForEach(model.groceries) { product in
        Button {
          onSelect(product)
        } label: {
          BankProductCardView(product: product, width: BankStyle.Size.productSmall)
        }
        .buttonStyle(.plain)
      }
    }
    .bankBleed(BankStyle.Spacing.inset)
  }
}

#Preview {
  NavigationStack {
    BankCityGroceryView(model: CityViewModel()) { _ in }
      .padding()
      .background(BankStyle.Colors.canvas)
  }
  .environment(BankViewModel())
}
