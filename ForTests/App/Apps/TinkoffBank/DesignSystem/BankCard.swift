import SwiftUI

struct BankCard: View {
  let digits: String
  var color: Color = .indigo
  var body: some View {
    RoundedRectangle(cornerRadius: 7).fill(
      LinearGradient(
        colors: [color, .black.opacity(0.9)], startPoint: .topLeading, endPoint: .bottomTrailing)
    )
    .aspectRatio(1.58, contentMode: .fit)
    .overlay(alignment: .topTrailing) {
      Image(systemName: "wave.3.right").font(.caption2).padding(4)
    }
    .overlay(alignment: .bottomLeading) {
      Text(digits).font(.caption2.bold().monospacedDigit()).padding(4)
    }
    .foregroundStyle(.white).accessibilityElement(children: .combine).accessibilityLabel(
      "Карта \(digits)")
  }
}
#Preview {
  HStack {
    BankCard(digits: "1906")
    BankCard(digits: "1184", color: .pink)
  }.padding()
}
