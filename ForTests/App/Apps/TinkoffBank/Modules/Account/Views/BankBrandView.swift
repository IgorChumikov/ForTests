import SwiftUI

/// Круглый знак бренда с жёлтой плашкой кэшбэка и названием под ним.
struct BankBrandView: View {
  // MARK: - Constants

  private enum Constants {
    static let size: CGFloat = 72
    static let width: CGFloat = 80
    static let badgeOffset = CGSize(width: 6, height: -6)
    static let badgeVerticalPadding: CGFloat = 2
    static let badgeBorder: CGFloat = 2
  }

  // MARK: - Public Properties

  let brand: BankBrand

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.small) {
      BankMarkStackView(marks: [brand.mark], size: Constants.size, border: .clear)
        .overlay(alignment: .topTrailing) {
          Text(brand.cashback.bankTranslated)
            .font(BankStyle.Typography.label.weight(.semibold))
            .foregroundStyle(.black)
            .padding(.horizontal, BankStyle.Spacing.compact)
            .padding(.vertical, Constants.badgeVerticalPadding)
            .background(BankStyle.Colors.brand, in: .capsule)
            .overlay(Capsule().stroke(BankStyle.Colors.surface, lineWidth: Constants.badgeBorder))
            .offset(Constants.badgeOffset)
        }
      Text(brand.name.bankTranslated)
        .font(BankStyle.Typography.label)
        .multilineTextAlignment(.center)
        .lineLimit(2)
    }
    .frame(width: Constants.width)
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  BankBrandView(brand: RewardsViewModel.sampleBrands[0])
    .padding()
}
