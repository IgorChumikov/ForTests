import SwiftUI

/// Аватар ассистента поддержки: жёлтый круг с буквой демо-бренда.
struct BankAssistantAvatarView: View {
  // MARK: - Constants

  private enum Constants {
    static var letter: String { String(localized: "Б", comment: "Буква на аватаре ассистента: «Банк»") }
    static let letterSizeRatio: CGFloat = 0.5
    static let letterOpacity = 0.85
  }

  // MARK: - Public Properties

  var size = BankStyle.Size.chatHeaderAvatar

  // MARK: - Body

  var body: some View {
    Text(Constants.letter)
      .font(.system(size: size * Constants.letterSizeRatio, weight: .heavy, design: .rounded))
      .foregroundStyle(.black.opacity(Constants.letterOpacity))
      .frame(width: size, height: size)
      .background(BankStyle.Colors.brand, in: .circle)
      .accessibilityHidden(true)
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankAssistantAvatarView()
    BankAssistantAvatarView(size: BankStyle.Size.chatAvatar)
  }
}
