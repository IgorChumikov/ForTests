import SwiftUI

/// Голубая карточка предложения в истории операций: рассрочка, налоговый вычет.
struct BankHistoryOfferView: View {
  // MARK: - Constants

  private enum Constants {
    static let width: CGFloat = 300
  }

  // MARK: - Public Properties

  let title: String
  let subtitle: String
  let icon: String

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.medium) {
      Image(systemName: icon)
        .font(.title)
        .frame(width: BankStyle.Size.thumbnail)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(title.bankTranslated)
          .font(BankStyle.Typography.cardTitle)
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.body)
          .lineLimit(1)
      }
      Spacer(minLength: .zero)
    }
    .foregroundStyle(BankStyle.Colors.accent)
    .padding(BankStyle.Spacing.page)
    .frame(width: Constants.width, alignment: .leading)
    .background(BankStyle.Colors.infoPale, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  BankHistoryOfferView(
    title: "Доступна рассрочка",
    subtitle: "Для 3 операций на сумму 15 138 ₽",
    icon: "chart.pie.fill"
  )
  .padding()
}
