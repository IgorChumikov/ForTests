import SwiftUI

/// Строка счёта: иконка, баланс, необязательный бейдж, название и карты.
struct BankAccountRowView: View {
  // MARK: - Nested Types

  /// Бейдж справа от баланса.
  enum Badge: Hashable {
    /// Кэшбэк рублями: тёмная плашка с короной.
    case bonus(String)
    /// Баллы: тёмная плашка с печатью.
    case points(String)
    /// Доход: зелёная плашка.
    case income(String)
  }

  // MARK: - Constants

  private enum Constants {
    static let incomeFillOpacity = 0.14
    static let iconGlyphRatio: CGFloat = 0.46
    static let verifiedSize: CGFloat = 20
    static let cardWidth: CGFloat = 50
    static let mutedIconColor = Color(white: 0.82)
  }

  // MARK: - Public Properties

  let name: String
  let balance: String
  /// Сумма в другой валюте мелким серым текстом под балансом, например «≈ $1,392.43».
  var secondaryBalance: String?
  let icon: String
  let cards: [String]
  var badge: Badge?
  /// Скрытый счёт: серая иконка.
  var isMuted = false
  var isVerified = false
  /// Нажатие на миниатюру карты; без обработчика карты не нажимаются.
  var onCardTap: ((String) -> Void)?

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .title) private var iconSize = BankStyle.Size.thumbnail

  // MARK: - Body

  var body: some View {
    HStack(alignment: .top, spacing: BankStyle.Spacing.page) {
      iconView
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.tiny) {
          Text(balance)
            .font(BankStyle.Typography.amount)
          Spacer(minLength: BankStyle.Spacing.tiny)
          if let badge {
            badgeLabel(badge)
          }
        }
        if let secondaryBalance {
          Text(secondaryBalance.bankTranslated)
            .font(BankStyle.Typography.label.monospacedDigit())
            .foregroundStyle(.secondary)
        }
        Text(name.bankTranslated)
          .font(BankStyle.Typography.body)
        if !cards.isEmpty {
          cardsCarousel
            .padding(.top, BankStyle.Spacing.small)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
  }

  // MARK: - UI Components

  private var iconView: some View {
    Image(systemName: icon)
      .font(.system(size: iconSize * Constants.iconGlyphRatio, weight: .semibold))
      .foregroundStyle(.white)
      .frame(width: iconSize, height: iconSize)
      .background(isMuted ? Constants.mutedIconColor : BankStyle.Colors.accent, in: .circle)
      .overlay(alignment: .bottomTrailing) {
        if isVerified {
          Image(systemName: "checkmark.circle.fill")
            .font(.system(size: Constants.verifiedSize * 0.8, weight: .bold))
            .foregroundStyle(.white, BankStyle.Colors.positive)
            .background(.white, in: .circle)
            .offset(x: BankStyle.Spacing.tiny, y: BankStyle.Spacing.tiny)
        }
      }
      .accessibilityHidden(true)
  }

  private var cardsCarousel: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small) {
      ForEach(cards, id: \.self) { digits in
        if let onCardTap {
          Button {
            onCardTap(digits)
          } label: {
            BankCardView(digits: digits)
          }
          .buttonStyle(.plain)
          .frame(width: Constants.cardWidth)
        } else {
          BankCardView(digits: digits)
            .frame(width: Constants.cardWidth)
        }
      }
    }
  }

  // MARK: - Private Methods

  @ViewBuilder
  private func badgeLabel(_ badge: Badge) -> some View {
    switch badge {
    case .bonus(let text):
      darkBadge(text, symbol: "crown.fill")
    case .points(let text):
      darkBadge(text, symbol: "seal.fill")
    case .income(let text):
      Text(text.bankTranslated)
        .font(BankStyle.Typography.label.bold().monospacedDigit())
        .foregroundStyle(BankStyle.Colors.positive)
        .padding(.horizontal, BankStyle.Spacing.small)
        .padding(.vertical, BankStyle.Spacing.tiny)
        .background(BankStyle.Colors.positive.opacity(Constants.incomeFillOpacity), in: .capsule)
    }
  }

  private func darkBadge(_ text: String, symbol: String) -> some View {
    Label(text, systemImage: symbol)
      .font(BankStyle.Typography.label.bold().monospacedDigit())
      .labelStyle(.titleAndIcon)
      .foregroundStyle(.white)
      .padding(.horizontal, BankStyle.Spacing.small)
      .padding(.vertical, BankStyle.Spacing.tiny)
      .background(BankStyle.Colors.reward, in: .capsule)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankAccountRowView(
      name: "Получка",
      balance: "5 000 ₽",
      icon: "rublesign.circle.fill",
      cards: ["1906", "1184"],
      badge: .bonus("63 ₽")
    )
    BankAccountRowView(
      name: "Инвестиции",
      balance: "83 ₽",
      icon: "briefcase.fill",
      cards: [],
      badge: .income("+7 ₽ · 10,27%"),
      isMuted: true
    )
    BankAccountRowView(
      name: "Платёжный счёт",
      balance: "120 ₽",
      icon: "rublesign",
      cards: ["9392"],
      isMuted: true,
      isVerified: true
    )
  }
  .padding()
}
