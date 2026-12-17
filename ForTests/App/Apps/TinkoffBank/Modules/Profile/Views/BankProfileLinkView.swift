import SwiftUI

/// Карточка-ссылка профиля: заголовок, серая подпись и иконка в светлом круге справа.
struct BankProfileLinkView: View {
  // MARK: - Constants

  private enum Constants {
    static let iconSize: CGFloat = 42
  }

  // MARK: - Public Properties

  let title: String
  let subtitle: String
  let icon: String

  // MARK: - Body

  var body: some View {
    BankPanelView {
      HStack(alignment: .top, spacing: BankStyle.Spacing.medium) {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
          Text(title.bankTranslated)
            .font(BankStyle.Typography.heading)
          Text(subtitle.bankTranslated)
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.leading)
        Spacer(minLength: .zero)
        Image(systemName: icon)
          .font(.title3)
          .foregroundStyle(BankStyle.Colors.accent)
          .frame(width: Constants.iconSize, height: Constants.iconSize)
          .background(BankStyle.Colors.inset, in: .circle)
          .accessibilityHidden(true)
      }
    }
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  BankProfileLinkView(title: "Заказы", subtitle: "Все ваши покупки у партнёров и билеты", icon: "ticket.fill")
    .padding()
}
