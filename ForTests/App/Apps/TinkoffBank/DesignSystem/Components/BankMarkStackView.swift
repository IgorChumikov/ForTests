import SwiftUI

/// Знаки партнёров внахлёст: каждый следующий круг заходит на предыдущий.
struct BankMarkStackView: View {
  // MARK: - Constants

  private enum Constants {
    static let overlapRatio: CGFloat = 0.3
    static let borderWidth: CGFloat = 2
    static let symbolRatio: CGFloat = 0.42
  }

  // MARK: - Public Properties

  let marks: [BankMark]
  var size = BankStyle.Size.thumbnail
  /// Цвет обводки, совпадающий с фоном под знаками.
  var border = BankStyle.Colors.surface

  // MARK: - Body

  var body: some View {
    HStack(spacing: -size * Constants.overlapRatio) {
      ForEach(marks.indices, id: \.self) { index in
        Image(systemName: marks[index].symbol)
          .font(.system(size: size * Constants.symbolRatio, weight: .semibold))
          .foregroundStyle(.white)
          .frame(width: size, height: size)
          .background(marks[index].color, in: .circle)
          .overlay(Circle().stroke(border, lineWidth: Constants.borderWidth))
      }
    }
    .accessibilityHidden(true)
  }
}

#Preview {
  BankMarkStackView(marks: [
    BankMark(symbol: "bag.fill", color: .purple),
    BankMark(symbol: "cart.fill", color: .green),
    BankMark(symbol: "gift.fill", color: .pink),
  ])
  .padding()
}
