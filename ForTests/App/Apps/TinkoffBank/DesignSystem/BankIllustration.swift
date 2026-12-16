import SwiftUI

/// Объёмная иллюстрация из SF Symbol: символ стоит на светлом подиуме с мягкой тенью.
/// Заменяет фирменные 3D-рендеры, которые нельзя переносить в проект.
struct BankIllustration: View {
  let symbol: String
  var primary = BankStyle.Colors.brand
  var secondary = Color(white: 0.78)
  var size: CGFloat = 64
  var showsPedestal = true
  var body: some View {
    VStack(spacing: -size * 0.12) {
      Image(systemName: symbol)
        .resizable().scaledToFit()
        .symbolRenderingMode(.palette)
        .foregroundStyle(primary, secondary)
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.18), radius: size * 0.08, y: size * 0.06)
        .zIndex(1)
      if showsPedestal {
        Ellipse()
          .fill(LinearGradient(colors: [.white, Color(white: 0.88)], startPoint: .top, endPoint: .bottom))
          .frame(width: size * 1.35, height: size * 0.36)
          .shadow(color: .black.opacity(0.08), radius: size * 0.06, y: size * 0.04)
      }
    }
    .accessibilityHidden(true)
  }
}

#Preview {
  HStack(spacing: 24) {
    BankIllustration(symbol: "lock.shield.fill")
    BankIllustration(symbol: "creditcard.fill", primary: .black, size: 48)
    BankIllustration(symbol: "gift.fill", showsPedestal: false)
  }.padding().background(BankStyle.Colors.canvas)
}
