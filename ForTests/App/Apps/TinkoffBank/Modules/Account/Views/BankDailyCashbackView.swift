import SwiftUI

/// Блок «Кэшбэк дня»: градиентная карточка со знаками партнёров и серией визитов.
struct BankDailyCashbackView: View {
  // MARK: - Constants

  private enum Constants {
    static let gradient = [
      Color.blue.opacity(0.14),
      Color.purple.opacity(0.1),
      Color.pink.opacity(0.12),
    ]
    static let streakFillOpacity = 0.7
    static let streakBackgroundOpacity = 0.7
    static let segmentHeight: CGFloat = 6
    static let markSize: CGFloat = 40
  }

  // MARK: - Public Properties

  let marks: [BankMark]
  let streakLength: Int
  let visitedDays: Int
  let isClaimed: Bool
  let onClaim: () -> Void

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
      HStack(alignment: .top, spacing: BankStyle.Spacing.small) {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
          Text("Кэшбэк дня")
            .font(BankStyle.Typography.heading)
          Text("Самое выгодное сегодня")
            .font(BankStyle.Typography.body)
        }
        Spacer(minLength: .zero)
        BankMarkStackView(marks: marks, size: Constants.markSize, border: .clear)
      }
      .padding(.horizontal, BankStyle.Spacing.small)
      streak
    }
    .padding(BankStyle.Spacing.small)
    .padding(.top, BankStyle.Spacing.small)
    .background(
      LinearGradient(colors: Constants.gradient, startPoint: .topLeading, endPoint: .bottomTrailing),
      in: .rect(cornerRadius: BankStyle.CornerRadius.sheet)
    )
  }

  // MARK: - UI Components

  private var streak: some View {
    Button(action: onClaim) {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.medium) {
        Text(streakTitle)
          .font(BankStyle.Typography.body)
          .foregroundStyle(.primary)
          .multilineTextAlignment(.leading)
        HStack(spacing: BankStyle.Spacing.small) {
          ForEach(0..<streakLength, id: \.self) { day in
            Capsule()
              .fill(segmentColor(isVisited: day < visitedDays))
              .frame(height: Constants.segmentHeight)
          }
        }
        .accessibilityLabel("Засчитано дней: \(visitedDays) из \(streakLength)")
      }
      .padding(BankStyle.Spacing.page)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(
        BankStyle.Colors.surface.opacity(Constants.streakBackgroundOpacity),
        in: .rect(cornerRadius: BankStyle.CornerRadius.large)
      )
    }
    .buttonStyle(.plain)
    // Повторное нажатие ничего не начисляет, а `disabled` приглушил бы карточку.
    .allowsHitTesting(!isClaimed)
  }

  private var streakTitle: LocalizedStringKey {
    isClaimed ? "Бонус за сегодня получен, заходите завтра" : "Заходите \(streakLength) дней и получите подарок"
  }

  // MARK: - Private Methods

  private func segmentColor(isVisited: Bool) -> Color {
    isVisited ? BankStyle.Colors.accent.opacity(Constants.streakFillOpacity) : BankStyle.Colors.inset
  }
}

#Preview {
  BankDailyCashbackView(
    marks: RewardsViewModel.sampleDailyMarks,
    streakLength: 5,
    visitedDays: 1,
    isClaimed: false
  ) {}
  .padding()
}
