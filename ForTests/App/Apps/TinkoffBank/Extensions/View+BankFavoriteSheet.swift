import SwiftUI

/// Лист предложения: иконка, заголовок и кнопка «В избранное» / «Убрать из избранного».
private struct BankFavoriteSheetModifier: ViewModifier {
  // MARK: - Constants

  private enum Constants {
    static let sheetSpacing: CGFloat = 20
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  let color: Color
  @Binding var isPresented: Bool

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  func body(content: Content) -> some View {
    content.sheet(isPresented: $isPresented) {
      VStack(spacing: Constants.sheetSpacing) {
        Image(systemName: icon)
          .font(.largeTitle)
          .foregroundStyle(color)
          .accessibilityHidden(true)
        Text(title.bankTranslated)
          .font(.title2.bold())
          .multilineTextAlignment(.center)
        Button(bank.isFavorite(title) ? "Убрать из избранного" : "В избранное") {
          bank.toggleFavorite(title)
          isPresented = false
        }
        .buttonStyle(.borderedProminent)
      }
      .padding()
      .presentationDetents([.medium])
      .presentationDragIndicator(.visible)
    }
  }
}

extension View {
  /// Показывает лист предложения с кнопкой избранного.
  func bankFavoriteSheet(
    title: String,
    icon: String,
    color: Color,
    isPresented: Binding<Bool>
  ) -> some View {
    modifier(BankFavoriteSheetModifier(title: title, icon: icon, color: color, isPresented: isPresented))
  }
}
