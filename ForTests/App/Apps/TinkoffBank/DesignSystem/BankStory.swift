import SwiftUI

struct BankStory: View {
  let title: String
  let image: String
  let icon: String
  @ScaledMetric private var size = BankStyle.Spacing.story
  var body: some View {
    let shape = RoundedRectangle(cornerRadius: BankStyle.CornerRadius.tile)
    VStack(alignment: .leading, spacing: 0) {
      Image(systemName: icon).font(.title3).foregroundStyle(BankStyle.Colors.brand)
      Spacer()
      Text(title).font(BankStyle.Typography.small.bold()).foregroundStyle(.white)
        .multilineTextAlignment(.leading).lineLimit(3).minimumScaleFactor(0.8)
    }.padding(BankStyle.Spacing.small).frame(width: size, height: size, alignment: .leading)
      .background {
        ZStack(alignment: .topTrailing) {
          Color(white: 0.12)
          Image(systemName: image).resizable().scaledToFit()
            .symbolRenderingMode(.palette).foregroundStyle(
              .white.opacity(0.72), BankStyle.Colors.accent, BankStyle.Colors.brand
            )
            .frame(width: size * 0.68, height: size * 0.64)
            .rotationEffect(.degrees(-14))
            .offset(x: size * 0.09)
          LinearGradient(
            colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
        }.accessibilityHidden(true)
      }
      .clipShape(shape).overlay(shape.strokeBorder(BankStyle.Colors.accent.opacity(0.6)))
  }
}
#Preview {
  HStack {
    BankStory(title: "Париж", image: "mountain.2.fill", icon: "map")
    BankStory(title: "Покупки", image: "gift.fill", icon: "bag")
  }
}
