import SwiftUI

/// Лист товара: крупная карточка, баллы, избранное и демо-покупка.
struct BankProductDetailView: View {
  // MARK: - Constants

  private enum Constants {
    static let cardScale: CGFloat = 1.6
  }

  // MARK: - Public Properties

  let product: BankProduct

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      BankProductCardView(product: product, width: BankStyle.Size.productLarge * Constants.cardScale)
        .frame(maxWidth: .infinity)
      if let points = product.points {
        Label("Вернём \(points.formatted()) баллов", systemImage: "circle.fill")
          .font(BankStyle.Typography.body)
          .foregroundStyle(BankStyle.Colors.positive)
      }
      Button(bank.isFavorite(product.name) ? "Убрать из избранного" : "В избранное") {
        bank.toggleFavorite(product.name)
      }
      .buttonStyle(.bordered)
      .frame(maxWidth: .infinity)
      Button("Купить за \(product.price.rubles)") {
        dismiss()
        bank.alertMessage = String(localized: "Демо: заказ «\(product.name)» не оформляется")
      }
      .buttonStyle(.bankPrimary)
    }
    .padding(BankStyle.Spacing.page)
    .presentationDetents([.large])
    .presentationDragIndicator(.visible)
  }
}

#Preview {
  BankProductDetailView(product: CityViewModel.sampleShoppingProducts[0])
    .environment(BankViewModel())
}
