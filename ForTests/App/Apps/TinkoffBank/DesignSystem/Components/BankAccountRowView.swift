import SwiftUI

/// Строка счёта: иконка, баланс, необязательный бейдж бонусов, название и карты.
struct BankAccountRowView: View {
  // MARK: - Public Properties

  let name: String
  let balance: String
  let icon: String
  let cards: [String]
  var badge: String?

  // MARK: - Body

  var body: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.medium) {
      Image(systemName: icon)
        .font(.largeTitle)
        .symbolRenderingMode(.palette)
        .foregroundStyle(.white, BankStyle.Colors.accent)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.compact) {
        HStack(spacing: BankStyle.Spacing.tiny) {
          Text(balance).font(BankStyle.Typography.amount)
          Spacer(minLength: BankStyle.Spacing.tiny)
          if let badge {
            badgeLabel(badge)
          }
        }
        Text(name).font(BankStyle.Typography.detail)
        if !cards.isEmpty {
          cardsCarousel
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
  }

  // MARK: - UI Components

  private var cardsCarousel: some View {
    BankCarouselView(spacing: BankStyle.Spacing.compact) {
      ForEach(cards, id: \.self) { digits in
        BankCardView(digits: digits)
          .frame(width: BankStyle.Size.thumbnail)
      }
    }
  }

  // MARK: - Private Methods

  private func badgeLabel(_ text: String) -> some View {
    Label(text, systemImage: "crown.fill")
      .font(BankStyle.Typography.small.bold())
      .foregroundStyle(.white)
      .padding(.horizontal, BankStyle.Spacing.compact)
      .padding(.vertical, BankStyle.Spacing.tiny)
      .background(BankStyle.Colors.reward, in: .capsule)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankAccountRowView(
      name: "Дебетовая",
      balance: "500 ₽",
      icon: "creditcard",
      cards: ["4567"],
      badge: "10 ₽"
    )
    BankAccountRowView(name: "Вклад", balance: "0 ₽", icon: "house", cards: [])
  }
  .padding()
}
