import SwiftUI

/// Ряд круглых демонстрационных знаков партнёров кэшбэка.
struct BankPartnerMarksView: View {
  // MARK: - Public Properties

  var symbols = ["m.square.fill", "cup.and.saucer.fill", "bolt.fill"]

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      ForEach(symbols.indices, id: \.self) { index in
        Image(systemName: symbols[index])
          .foregroundStyle(.white)
          .frame(width: BankStyle.Size.mark, height: BankStyle.Size.mark)
          .background(
            BankStyle.Colors.partners[index % BankStyle.Colors.partners.count],
            in: .circle
          )
      }
    }
    .accessibilityHidden(true)
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankPartnerMarksView()
    BankPartnerMarksView(symbols: ["star.fill"])
  }
}
