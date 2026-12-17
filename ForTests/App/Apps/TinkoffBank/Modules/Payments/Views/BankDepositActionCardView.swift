import SwiftUI

/// Серая карточка действия под списком счетов: заголовок сверху, иллюстрация в правом нижнем углу.
struct BankDepositActionCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let height: CGFloat = 120
    static let illustrationSize: CGFloat = 56
  }

  // MARK: - Public Properties

  let title: String
  let symbol: String

  // MARK: - Body

  var body: some View {
    Text(title.bankTranslated)
      .font(BankStyle.Typography.cardTitle)
      .foregroundStyle(.primary)
      .multilineTextAlignment(.leading)
      .padding(BankStyle.Spacing.page)
      .frame(maxWidth: .infinity, minHeight: Constants.height, alignment: .topLeading)
      .overlay(alignment: .bottomTrailing) {
        BankIllustrationView(symbol: symbol, size: Constants.illustrationSize, showsPedestal: false)
          .padding([.trailing, .bottom], BankStyle.Spacing.medium)
      }
      .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
      .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.page) {
    BankDepositActionCardView(title: "По QR-коду", symbol: "qrcode.viewfinder")
    BankDepositActionCardView(title: "Создать сбор денег", symbol: "person.crop.circle.badge.plus")
  }
  .padding()
}
