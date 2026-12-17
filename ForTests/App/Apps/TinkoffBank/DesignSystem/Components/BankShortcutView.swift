import SwiftUI

/// Квадратная плитка быстрого действия: иконка сверху, подпись в две строки снизу.
struct BankShortcutView: View {
  // MARK: - Constants

  private enum Constants {
    static let titleLineLimit = 2
    static let minimumScaleFactor: CGFloat = 0.8
  }

  // MARK: - Public Properties

  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  var fill = BankStyle.Colors.canvas
  /// Если задано, в правом верхнем углу показывается крестик удаления.
  var removeAction: (() -> Void)?

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .footnote) private var width = BankStyle.Size.shortcutWidth
  @ScaledMetric(relativeTo: .footnote) private var height = BankStyle.Size.shortcutHeight

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Image(systemName: icon)
        .font(.title3)
        .symbolRenderingMode(.hierarchical)
        .foregroundStyle(tint)
        .accessibilityHidden(true)
      Spacer(minLength: BankStyle.Spacing.tiny)
      Text(title.bankTranslated)
        .font(BankStyle.Typography.caption.weight(.medium))
        .foregroundStyle(.primary)
        .multilineTextAlignment(.leading)
        .lineLimit(Constants.titleLineLimit)
        .minimumScaleFactor(Constants.minimumScaleFactor)
    }
    .padding(BankStyle.Spacing.regular)
    .frame(width: width, height: height, alignment: .topLeading)
    .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
    .overlay(alignment: .topTrailing) { removeButton }
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.tile))
  }

  // MARK: - UI Components

  @ViewBuilder
  private var removeButton: some View {
    if let removeAction {
      Button("Убрать", systemImage: "xmark", action: removeAction)
        .labelStyle(.iconOnly)
        .font(BankStyle.Typography.caption.bold())
        .foregroundStyle(.secondary)
        .padding(BankStyle.Spacing.small)
        .contentShape(.rect)
    }
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankShortcutView(
      title: "Копилка → Получка",
      icon: "arrow.left.arrow.right",
      fill: BankStyle.Colors.infoPale
    ) {}
    BankShortcutView(title: "Между счетами", icon: "arrow.left.arrow.right")
    BankShortcutView(title: "Зарубежный банк", icon: "globe", tint: BankStyle.Colors.positive)
  }
  .padding()
  .background(BankStyle.Colors.surface)
}
