import SwiftUI

struct BankCarousel<Content: View>: View {
  var spacing = BankStyle.Spacing.medium
  var alignment = VerticalAlignment.center
  @ViewBuilder var content: () -> Content
  var body: some View {
    ScrollView(.horizontal) {
      HStack(alignment: alignment, spacing: spacing, content: content).scrollTargetLayout()
    }.scrollIndicators(.hidden).scrollTargetBehavior(.viewAligned)
  }
}
#Preview { BankCarousel { ForEach(1...10, id: \.self) { Text("Счёт \($0)").padding() } } }
