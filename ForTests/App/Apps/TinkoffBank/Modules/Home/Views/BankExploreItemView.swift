import SwiftUI

/// Карточка маршрута или товара: градиент с иконкой и подписи.
struct BankExploreItemView: View {
  // MARK: - Nested Types

  enum Style {
    /// Высокая карточка маршрута с текстом поверх фона.
    case route
    /// Карточка товара с названием и ценой под картинкой.
    case product
  }

  // MARK: - Constants

  private enum Constants {
    static let routeSize = CGSize(width: 250, height: 300)
    static let productHeight: CGFloat = 170
    static let symbolRatio: CGFloat = 0.42
    static let routeSymbolOpacity = 0.55
  }

  // MARK: - Public Properties

  let item: ExploreViewModel.Item
  let style: Style

  // MARK: - Private Properties

  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    Button {
      isDetailPresented = true
    } label: {
      switch style {
      case .route: route
      case .product: product
      }
    }
    .buttonStyle(.plain)
    .bankFavoriteSheet(
      title: item.title,
      icon: item.symbol,
      color: item.colors.last ?? BankStyle.Colors.accent,
      isPresented: $isDetailPresented
    )
  }

  // MARK: - UI Components

  private var route: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      Spacer(minLength: .zero)
      Text(item.title.bankTranslated)
        .font(BankStyle.Typography.heading)
      if let price = item.price {
        Text("от \(price.rubles)")
          .font(.title.bold())
      }
      if let details = item.details {
        Text(details.bankTranslated)
          .font(.body)
          .foregroundStyle(BankStyle.Colors.secondaryOnDark)
      }
    }
    .foregroundStyle(.white)
    .padding(BankStyle.Spacing.page)
    .frame(width: Constants.routeSize.width, height: Constants.routeSize.height, alignment: .leading)
    .background { artwork(opacity: Constants.routeSymbolOpacity, alignment: .top) }
    .clipShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
  }

  private var product: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
      artwork(opacity: 1, alignment: .center)
        .frame(height: Constants.productHeight)
        .clipShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
      Text(item.price?.rubles ?? "")
        .font(BankStyle.Typography.cardTitle)
      Text(item.title.bankTranslated)
        .font(BankStyle.Typography.body)
        .foregroundStyle(.secondary)
        .lineLimit(1)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  // MARK: - Private Methods

  private func artwork(opacity: Double, alignment: Alignment) -> some View {
    GeometryReader { proxy in
      LinearGradient(colors: item.colors, startPoint: .top, endPoint: .bottom)
        .overlay(alignment: alignment) {
          Image(systemName: item.symbol)
            .resizable()
            .scaledToFit()
            .frame(width: proxy.size.width * Constants.symbolRatio)
            .foregroundStyle(style == .route ? AnyShapeStyle(.white.opacity(opacity)) : AnyShapeStyle(.secondary))
            .padding(.top, alignment == .top ? proxy.size.height * 0.15 : 0)
            .accessibilityHidden(true)
        }
    }
  }
}
