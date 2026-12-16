import SwiftUI

struct BankMeter: View {
  let values: [Double]
  var colors: [Color] = [.teal, .orange, .pink, .purple]
  var body: some View {
    GeometryReader { proxy in
      HStack(spacing: 0) {
        ForEach(values.indices, id: \.self) { index in
          Rectangle().fill(index < colors.count ? colors[index] : .secondary).frame(
            width: proxy.size.width * max(0, values[index])
              / max(1, values.reduce(0) { $0 + max(0, $1) }))
        }
      }
    }.frame(height: 9).background(BankStyle.Colors.inset).clipShape(.capsule)
  }
}
#Preview {
  VStack {
    BankMeter(values: [60, 20, 10, 10])
    BankMeter(values: [])
  }.padding()
}
