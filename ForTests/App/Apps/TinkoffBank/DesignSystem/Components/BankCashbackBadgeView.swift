import SwiftUI

/// Зелёная плашка кэшбэка с монеткой: «до 34%» или баллы.
struct BankCashbackBadgeView: View {
  // MARK: - Constants

  private enum Constants {
    static let horizontalPadding: CGFloat = 7
    static let verticalPadding: CGFloat = 3
  }

  // MARK: - Public Properties

  let text: String

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.tiny) {
      Image(systemName: "circle.fill")
        .font(BankStyle.Typography.small)
        .imageScale(.small)
        .accessibilityHidden(true)
      Text(text.bankTranslated)
        .font(BankStyle.Typography.caption.bold())
        .monospacedDigit()
    }
    .foregroundStyle(BankStyle.Colors.cashbackText)
    .padding(.horizontal, Constants.horizontalPadding)
    .padding(.vertical, Constants.verticalPadding)
    .background(BankStyle.Colors.cashback, in: .capsule)
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("Кэшбэк \(text)")
  }
}

// MARK: - Initialization

extension BankCashbackBadgeView {
  init(upTo percent: Int) {
    self.init(text: String(localized: "до \(percent)%"))
  }

  init(points: Int) {
    self.init(text: points.formatted())
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankCashbackBadgeView(upTo: 34)
    BankCashbackBadgeView(points: 4748)
  }
  .padding()
}
