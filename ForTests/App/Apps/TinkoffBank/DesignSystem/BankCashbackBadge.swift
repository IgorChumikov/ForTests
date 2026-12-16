import SwiftUI

/// Зелёная плашка кэшбэка с монеткой: «до 34%» или баллы.
struct BankCashbackBadge: View {
  let text: String
  var body: some View {
    HStack(spacing: BankStyle.Spacing.tiny) {
      Image(systemName: "circle.fill").font(BankStyle.Typography.small).imageScale(.small).accessibilityHidden(true)
      Text(text).font(BankStyle.Typography.caption.bold()).monospacedDigit()
    }
    .foregroundStyle(BankStyle.Colors.cashbackText)
    .padding(.horizontal, BankStyle.Spacing.compact + 1)
    .padding(.vertical, BankStyle.Spacing.tiny - 1)
    .background(BankStyle.Colors.cashback, in: .capsule)
    .accessibilityLabel("Кэшбэк \(text)")
  }
}

extension BankCashbackBadge {
  init(upTo percent: Int) { self.init(text: "до \(percent)%") }
  init(points: Int) { self.init(text: points.formatted()) }
}

#Preview {
  HStack {
    BankCashbackBadge(upTo: 34)
    BankCashbackBadge(points: 4748)
  }.padding()
}
