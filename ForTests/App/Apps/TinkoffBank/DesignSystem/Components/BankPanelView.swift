import SwiftUI

/// Белая карточка со скруглением и мягкой тенью — основной контейнер секций.
struct BankPanelView<Content: View>: View {
  // MARK: - Public Properties

  var fill = BankStyle.Colors.surface
  @ViewBuilder var content: () -> Content

  // MARK: - Body

  var body: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.medium, content: content)
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(BankStyle.Spacing.inset)
      .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.panel))
      .shadow(
        color: BankStyle.Shadows.color,
        radius: BankStyle.Shadows.radius,
        y: BankStyle.Shadows.offset
      )
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankPanelView { Text("Счёт") }
    BankPanelView(fill: .mint.opacity(0.2)) { Text("Бонусы") }
  }
  .padding()
}
