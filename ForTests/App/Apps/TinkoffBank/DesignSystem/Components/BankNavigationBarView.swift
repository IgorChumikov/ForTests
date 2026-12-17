import SwiftUI

/// Компактная панель навигации с заголовком по центру и действием справа.
struct BankNavigationBarView<Trailing: View>: View {
  // MARK: - Public Properties

  let title: String
  @ViewBuilder var trailing: () -> Trailing

  // MARK: - Body

  var body: some View {
    ZStack {
      Text(title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
        .accessibilityAddTraits(.isHeader)
      HStack(spacing: .zero) {
        Spacer(minLength: .zero)
        trailing()
      }
    }
  }
}

#Preview {
  BankNavigationBarView(title: "Витрина") {
    Image(systemName: "magnifyingglass")
  }
  .padding()
}
