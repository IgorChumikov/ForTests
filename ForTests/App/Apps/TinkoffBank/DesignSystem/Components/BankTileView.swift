import SwiftUI

/// Кнопка быстрого действия главного экрана: иконка на белой плашке и подпись снизу.
struct BankTileView: View {
  // MARK: - Constants

  private enum Constants {
    static let titleLineLimit = 2
    static let minimumScaleFactor: CGFloat = 0.8
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  let action: () -> Void

  // MARK: - Body

  var body: some View {
    Button(action: action) {
      VStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: icon)
          .font(BankStyle.Typography.action)
          .foregroundStyle(tint)
          .frame(maxWidth: .infinity, minHeight: BankStyle.Size.tileButton)
          .background(
            BankStyle.Colors.surface,
            in: .rect(cornerRadius: BankStyle.CornerRadius.tile)
          )
        Text(title.bankTranslated)
          .font(BankStyle.Typography.small)
          .multilineTextAlignment(.center)
          .lineLimit(Constants.titleLineLimit, reservesSpace: true)
          .minimumScaleFactor(Constants.minimumScaleFactor)
      }
    }
    .buttonStyle(.plain)
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.medium) {
    BankTileView(title: "Внести", icon: "plus") {}
    BankTileView(title: "Перевести другу", icon: "person", tint: .orange) {}
  }
  .padding()
}
