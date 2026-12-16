import SwiftUI

struct BankCarousel<Content: View>: View {
  @ViewBuilder var content: () -> Content
  var body: some View {
    ScrollView(.horizontal) {
      HStack(spacing: BankStyle.Spacing.medium, content: content).scrollTargetLayout()
    }.scrollIndicators(.hidden).scrollTargetBehavior(.viewAligned)
  }
}
#Preview { BankCarousel { ForEach(1...10, id: \.self) { Text("Счёт \($0)").padding() } } }
