import SwiftUI

/// Карточка товара в листе: крупное изображение, цена и добавление в избранное.
struct BankProductDetail: View {
  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss
  let product: BankProduct
  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      BankProductCard(product: product, width: BankStyle.Size.productLarge * 1.6)
        .frame(maxWidth: .infinity)
      if let points = product.points {
        Label("Вернём \(points.formatted()) баллов", systemImage: "circle.fill")
          .font(BankStyle.Typography.body).foregroundStyle(BankStyle.Colors.positive)
      }
      Button(isFavorite ? "Убрать из избранного" : "В избранное") {
        if !bank.favorites.insert(product.name).inserted { bank.favorites.remove(product.name) }
      }.buttonStyle(.bordered).frame(maxWidth: .infinity)
      Button("Купить за \(product.price.rubles)") {
        dismiss()
        bank.notice = "Демо: заказ «\(product.name)» не оформляется"
      }.buttonStyle(.bankPrimary)
    }
    .padding(BankStyle.Spacing.page)
    .presentationDetents([.large])
    .presentationDragIndicator(.visible)
  }
  private var isFavorite: Bool { bank.favorites.contains(product.name) }
}

#Preview {
  BankProductDetail(product: CityViewModel().shopping[0]).environment(BankViewModel())
}
