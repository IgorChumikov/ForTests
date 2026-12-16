import SwiftUI

/// Баннер-предложение, который открывает лист с добавлением в избранное.
struct BankOfferView: View {
  // MARK: - Constants

  private enum Constants {
    static let sheetSpacing: CGFloat = 20
  }

  // MARK: - Public Properties

  let title: String
  var icon = "gift.fill"
  var color = Color.indigo
  var height: CGFloat = 150

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    BankBannerView(title: title, icon: icon, color: color, height: height) {
      isDetailPresented = true
    }
    .sheet(isPresented: $isDetailPresented) {
      detail
    }
  }

  // MARK: - UI Components

  private var detail: some View {
    VStack(spacing: Constants.sheetSpacing) {
      Image(systemName: icon)
        .font(.largeTitle)
        .foregroundStyle(color)
        .accessibilityHidden(true)
      Text(title)
        .font(.title2.bold())
      Button(bank.isFavorite(title) ? "Убрать из избранного" : "В избранное") {
        bank.toggleFavorite(title)
        isDetailPresented = false
      }
      .buttonStyle(.borderedProminent)
    }
    .presentationDetents([.medium])
    .presentationDragIndicator(.visible)
  }
}

#Preview("Светлая") {
  NavigationStack { BankOfferView(title: "Бонусы") }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankOfferView(title: "Бонусы") }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
