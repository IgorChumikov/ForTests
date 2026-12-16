import SwiftUI

struct BankBanner: View {
  let title: String
  let icon: String
  let color: Color
  var height: CGFloat = 150
  let action: () -> Void
  var body: some View {
    Button(action: action) {
      ZStack(alignment: .bottomLeading) {
        LinearGradient(
          colors: [color, .black.opacity(0.84)], startPoint: .topTrailing, endPoint: .bottomLeading
        )
        .overlay(alignment: .topTrailing) {
          Image(systemName: icon).resizable().scaledToFit().frame(height: height * 0.68)
            .foregroundStyle(.white.opacity(0.38)).rotationEffect(.degrees(-12)).padding(8)
        }
        Text(title).font(.headline).multilineTextAlignment(.leading).foregroundStyle(.white)
          .padding(14)
      }.frame(minHeight: height).clipShape(.rect(cornerRadius: BankStyle.CornerRadius.panel))
    }.buttonStyle(.plain)
  }
}
#Preview {
  VStack {
    BankBanner(title: "На море", icon: "water.waves", color: .cyan) {}
    BankBanner(title: "Мой дом", icon: "sofa.fill", color: .orange, height: 100) {}
  }.padding()
}
