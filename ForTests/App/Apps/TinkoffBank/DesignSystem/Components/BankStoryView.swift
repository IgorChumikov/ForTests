import SwiftUI

/// Квадратная карточка сторис с иллюстрацией, иконкой и подписью.
struct BankStoryView: View {
  // MARK: - Constants

  private enum Constants {
    static let background = Color(white: 0.12)
    static let imageWidthRatio: CGFloat = 0.68
    static let imageHeightRatio: CGFloat = 0.64
    static let imageOffsetRatio: CGFloat = 0.09
    static let imageRotation = Angle.degrees(-14)
    static let imageOpacity = 0.72
    static let gradientOpacity = 0.85
    static let borderOpacity = 0.6
    static let titleLineLimit = 3
    static let minimumScaleFactor: CGFloat = 0.8
  }

  // MARK: - Public Properties

  let story: BankStory

  // MARK: - Private Properties

  @ScaledMetric private var size = BankStyle.Size.story

  // MARK: - Body

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: BankStyle.CornerRadius.tile)
    VStack(alignment: .leading, spacing: .zero) {
      Image(systemName: story.icon)
        .font(.title3)
        .foregroundStyle(BankStyle.Colors.brand)
        .accessibilityHidden(true)
      Spacer(minLength: .zero)
      Text(story.title.bankTranslated)
        .font(BankStyle.Typography.small.bold())
        .foregroundStyle(.white)
        .multilineTextAlignment(.leading)
        .lineLimit(Constants.titleLineLimit)
        .minimumScaleFactor(Constants.minimumScaleFactor)
    }
    .padding(BankStyle.Spacing.small)
    .frame(width: size, height: size, alignment: .leading)
    .background { background }
    .clipShape(shape)
    .overlay(shape.strokeBorder(BankStyle.Colors.accent.opacity(Constants.borderOpacity)))
  }

  // MARK: - UI Components

  private var background: some View {
    ZStack(alignment: .topTrailing) {
      Constants.background
      Image(systemName: story.image)
        .resizable()
        .scaledToFit()
        .symbolRenderingMode(.palette)
        .foregroundStyle(
          .white.opacity(Constants.imageOpacity),
          BankStyle.Colors.accent,
          BankStyle.Colors.brand
        )
        .frame(width: size * Constants.imageWidthRatio, height: size * Constants.imageHeightRatio)
        .rotationEffect(Constants.imageRotation)
        .offset(x: size * Constants.imageOffsetRatio)
      LinearGradient(
        colors: [.clear, .black.opacity(Constants.gradientOpacity)],
        startPoint: .top,
        endPoint: .bottom
      )
    }
    .accessibilityHidden(true)
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankStoryView(story: BankStory.samples[2])
    BankStoryView(story: BankStory.samples[4])
  }
}
