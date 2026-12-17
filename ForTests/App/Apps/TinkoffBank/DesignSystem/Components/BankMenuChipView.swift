import SwiftUI

/// Серая капсула-фильтр с треугольником, по нажатию открывает меню выбора.
struct BankMenuChipView<Content: View>: View {
  // MARK: - Constants

  /// Вычисляемые свойства: в обобщённом типе нельзя хранить статические значения.
  private enum Constants {
    static var arrow: String { "arrowtriangle.down.fill" }
    static var arrowSize: CGFloat { 7 }
  }

  // MARK: - Public Properties

  let title: String
  @ViewBuilder var content: () -> Content

  // MARK: - Body

  var body: some View {
    Menu(content: content) {
      HStack(spacing: BankStyle.Spacing.small) {
        Text(title.bankTranslated)
          .font(BankStyle.Typography.body.weight(.medium))
          .lineLimit(1)
        Image(systemName: Constants.arrow)
          .font(.system(size: Constants.arrowSize))
          .accessibilityHidden(true)
      }
      .foregroundStyle(Color.primary)
      .padding(.horizontal, BankStyle.Spacing.inset)
      .frame(minHeight: BankStyle.Size.compactButton)
      .background(BankStyle.Colors.inset, in: .capsule)
      .contentShape(.capsule)
    }
    .menuStyle(.button)
    .buttonStyle(.plain)
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.small) {
    BankMenuChipView(title: "Декабрь") { Button("Сегодня") {} }
    BankMenuChipView(title: "Категории") { Button("Все") {} }
  }
  .padding()
}
