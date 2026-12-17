import SwiftUI

/// Серая карточка предложения: заголовок в три строки и знаки партнёров внизу.
struct BankRewardOfferCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let width: CGFloat = 150
    static let height: CGFloat = 150
    static let titleScaleFactor: CGFloat = 0.8
  }

  // MARK: - Public Properties

  let offer: BankRewardOffer

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
      Text(offer.title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
        .lineLimit(3)
        .minimumScaleFactor(Constants.titleScaleFactor)
        .fixedSize(horizontal: false, vertical: true)
      Spacer(minLength: .zero)
      BankMarkStackView(marks: offer.marks, border: BankStyle.Colors.canvas)
    }
    .padding(BankStyle.Spacing.inset)
    .frame(width: Constants.width, height: Constants.height, alignment: .leading)
    .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
  }
}

#Preview {
  BankRewardOfferCardView(
    offer: RewardsViewModel.sampleOffers(monthName: "январе")[0]
  )
  .padding()
}
