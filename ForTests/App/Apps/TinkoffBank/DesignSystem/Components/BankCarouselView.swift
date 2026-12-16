import SwiftUI

/// Горизонтальная лента с постраничной докруткой к элементам.
struct BankCarouselView<Content: View>: View {
  // MARK: - Public Properties

  var spacing = BankStyle.Spacing.medium
  var alignment = VerticalAlignment.center
  @ViewBuilder var content: () -> Content

  // MARK: - Body

  var body: some View {
    ScrollView(.horizontal) {
      HStack(alignment: alignment, spacing: spacing, content: content)
        .scrollTargetLayout()
    }
    .scrollIndicators(.hidden)
    .scrollTargetBehavior(.viewAligned)
  }
}

extension View {
  /// Растягивает ленту до краёв контейнера, сохраняя внутренний отступ первого элемента.
  /// - Parameter inset: Горизонтальный отступ контейнера, в который вложена лента.
  func bankBleed(_ inset: CGFloat) -> some View {
    padding(.horizontal, -inset)
      .contentMargins(.horizontal, inset, for: .scrollContent)
  }
}

#Preview {
  BankCarouselView {
    ForEach(1...10, id: \.self) { Text("Счёт \($0)").padding() }
  }
}
