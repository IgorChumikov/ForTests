import SwiftUI

struct BankPartnerMarks: View {
  var symbols = ["m.square.fill", "cup.and.saucer.fill", "bolt.fill"]
  var body: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      ForEach(symbols.indices, id: \.self) { index in
        Image(systemName: symbols[index]).foregroundStyle(.white)
          .frame(width: BankStyle.Spacing.mark, height: BankStyle.Spacing.mark)
          .background(
            BankStyle.Colors.partners[index % BankStyle.Colors.partners.count], in: .circle)
      }
    }.accessibilityHidden(true)
  }
}
#Preview {
  VStack {
    BankPartnerMarks()
    BankPartnerMarks(symbols: ["star.fill"])
  }
}
