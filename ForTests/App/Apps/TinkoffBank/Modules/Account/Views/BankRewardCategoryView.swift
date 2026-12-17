import SwiftUI

/// Плитка категории кэшбэка: иконка на сером квадрате и подпись под ним.
struct BankRewardCategoryView: View {
  // MARK: - Constants

  private enum Constants {
    static let width: CGFloat = 76
    static let selectionWidth: CGFloat = 2
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  var isSelected = false

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.small) {
      Image(systemName: icon)
        .font(.title2)
        .foregroundStyle(BankStyle.Colors.accent)
        .frame(width: BankStyle.Size.iconTile, height: BankStyle.Size.iconTile)
        .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.chip))
        .overlay {
          RoundedRectangle(cornerRadius: BankStyle.CornerRadius.chip)
            .stroke(isSelected ? BankStyle.Colors.accent : .clear, lineWidth: Constants.selectionWidth)
        }
      Text(title.bankTranslated)
        .font(BankStyle.Typography.label)
        .multilineTextAlignment(.center)
        .lineLimit(2)
        .foregroundStyle(.primary)
    }
    .frame(width: Constants.width)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
    .accessibilityAddTraits(isSelected ? .isSelected : [])
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankRewardCategoryView(title: "Новые", icon: "crown.fill", isSelected: true)
    BankRewardCategoryView(title: "Красота и уход", icon: "scissors")
  }
}
