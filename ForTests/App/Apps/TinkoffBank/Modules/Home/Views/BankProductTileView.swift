import SwiftUI

/// Плитка продукта банка: заголовок сверху слева, объёмная иконка на подиуме справа снизу.
struct BankProductTileView: View {
  // MARK: - Constants

  private enum Constants {
    static let illustrationSize: CGFloat = 40
  }

  // MARK: - Public Properties

  let title: String
  let symbol: String
  var primary = BankStyle.Colors.brand
  var secondary = BankStyle.Colors.illustrationGray
  let height: CGFloat

  // MARK: - Private Properties

  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    Button {
      isDetailPresented = true
    } label: {
      Text(title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
        .foregroundStyle(.primary)
        .multilineTextAlignment(.leading)
        .padding(BankStyle.Spacing.page)
        .padding(.trailing, Constants.illustrationSize)
        .frame(maxWidth: .infinity, minHeight: height, alignment: .topLeading)
        .overlay(alignment: .bottomTrailing) {
          BankIllustrationView(
            symbol: symbol,
            primary: primary,
            secondary: secondary,
            size: Constants.illustrationSize
          )
          .padding([.trailing, .bottom], BankStyle.Spacing.medium)
        }
        .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
        .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
    }
    .buttonStyle(.plain)
    .bankFavoriteSheet(title: title, icon: symbol, color: BankStyle.Colors.accent, isPresented: $isDetailPresented)
  }
}

#Preview {
  HStack(alignment: .top, spacing: BankStyle.Spacing.page) {
    BankProductTileView(title: "Взять деньги", symbol: "rublesign.circle.fill", height: 130)
    BankProductTileView(title: "Копить", symbol: "lock.fill", height: 200)
  }
  .padding()
  .background(BankStyle.Colors.canvas)
  .environment(BankViewModel())
}
