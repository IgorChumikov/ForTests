import SwiftUI

/// Квадратная плитка быстрого действия: иконка сверху, подпись в две строки снизу.
struct BankShortcut: View {
  let title: String
  let icon: String
  var tint = BankStyle.Colors.accent
  var fill = BankStyle.Colors.canvas
  /// Если задано, в правом верхнем углу показывается крестик удаления.
  var removeAction: (() -> Void)?
  @ScaledMetric(relativeTo: .footnote) private var width = BankStyle.Size.shortcutWidth
  @ScaledMetric(relativeTo: .footnote) private var height = BankStyle.Size.shortcutHeight
  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Image(systemName: icon).font(.title3).symbolRenderingMode(.hierarchical)
        .foregroundStyle(tint).accessibilityHidden(true)
      Spacer(minLength: BankStyle.Spacing.tiny)
      Text(title).font(BankStyle.Typography.caption.weight(.medium)).foregroundStyle(.primary)
        .multilineTextAlignment(.leading).lineLimit(2).minimumScaleFactor(0.8)
    }
    .padding(BankStyle.Spacing.small + 2)
    .frame(width: width, height: height, alignment: .topLeading)
    .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
    .overlay(alignment: .topTrailing) {
      if let removeAction {
        Button("Убрать", systemImage: "xmark", action: removeAction)
          .labelStyle(.iconOnly).font(BankStyle.Typography.caption.bold())
          .foregroundStyle(.secondary).padding(BankStyle.Spacing.small)
          .contentShape(.rect)
      }
    }
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.tile))
  }
}

#Preview {
  HStack {
    BankShortcut(
      title: "Накопительный → Получка", icon: "arrow.left.arrow.right",
      fill: BankStyle.Colors.infoPale
    ) {}
    BankShortcut(title: "Между счетами", icon: "arrow.left.arrow.right")
    BankShortcut(title: "Зарубежный банк", icon: "globe", tint: BankStyle.Colors.positive)
  }.padding().background(BankStyle.Colors.surface)
}
