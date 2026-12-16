import SwiftUI

struct BankCard: View {
  let digits: String
  var color: Color?
  private var design: Int {
    switch digits {
    case "1906": return 0
    case "1184": return 1
    case "2715": return 2
    case "9342": return 3
    default: return 4
    }
  }
  var body: some View {
    let shape = RoundedRectangle(cornerRadius: BankStyle.CornerRadius.card)
    shape.fill(color ?? BankStyle.Colors.card[design]).aspectRatio(1.58, contentMode: .fit)
      .overlay {
        if design == 4 {
          Image(systemName: "mountain.2.fill").resizable().scaledToFill().foregroundStyle(
            .white.opacity(0.4))
        } else {
          Image(
            systemName: ["leaf.fill", "circle.hexagongrid.fill", "chevron.right.2", "globe"][design]
          ).resizable().scaledToFit().foregroundStyle(
            design == 0 ? Color.pink : .white.opacity(0.35)
          ).frame(maxWidth: .infinity, alignment: .trailing)
        }
      }.clipShape(shape)
      .overlay(alignment: .bottomLeading) {
        Text(digits).font(BankStyle.Typography.micro).foregroundStyle(.white).padding(
          BankStyle.Spacing.tiny)
      }
      .accessibilityLabel("Карта \(digits)")
  }
}
#Preview {
  HStack {
    BankCard(digits: "1906")
    BankCard(digits: "1184", color: .pink)
  }.padding()
}
