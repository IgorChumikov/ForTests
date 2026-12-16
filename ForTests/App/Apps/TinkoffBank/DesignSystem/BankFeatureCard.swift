import SwiftUI

/// Карточка продукта: заголовок и подзаголовок сверху, иллюстрация в правом нижнем углу,
/// необязательная плашка кэшбэка внизу слева. Используется в «Городе» и «Витрине».
struct BankFeatureCard: View {
  let title: String
  var subtitle: String?
  let symbol: String
  var symbolColors: (Color, Color) = (BankStyle.Colors.brand, Color(white: 0.78))
  var fill = AnyShapeStyle(BankStyle.Colors.canvas)
  var foreground = Color.primary
  var cashback: Int?
  var height = BankStyle.Size.featureRegular
  var showsPedestal = true
  var body: some View {
    ZStack(alignment: .topLeading) {
      Rectangle().fill(fill)
      BankIllustration(
        symbol: symbol, primary: symbolColors.0, secondary: symbolColors.1,
        size: min(height, BankStyle.Size.featureRegular) * 0.42, showsPedestal: showsPedestal
      )
      .padding(BankStyle.Spacing.medium)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(title).font(BankStyle.Typography.cardTitle).foregroundStyle(foreground)
        if let subtitle {
          Text(subtitle).font(BankStyle.Typography.label).foregroundStyle(foreground.opacity(0.6))
            .fixedSize(horizontal: false, vertical: true)
        }
        Spacer(minLength: 0)
        if let cashback { BankCashbackBadge(upTo: cashback) }
      }
      .multilineTextAlignment(.leading)
      .padding(BankStyle.Spacing.inset)
      .padding(.trailing, subtitle == nil ? 0 : height * 0.35)
    }
    .frame(maxWidth: .infinity, minHeight: height, maxHeight: height)
    .clipShape(.rect(cornerRadius: BankStyle.CornerRadius.large))
    .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.large))
    .accessibilityElement(children: .combine)
  }
}

#Preview {
  VStack {
    BankFeatureCard(
      title: "Копить", subtitle: "Вклады, накопительные счета и инвестиционные продукты",
      symbol: "lock.square.stack.fill")
    HStack {
      BankFeatureCard(
        title: "Топливо", symbol: "fuelpump.fill", cashback: 17,
        height: BankStyle.Size.featureCompact)
      BankFeatureCard(
        title: "Работа", symbol: "briefcase.fill", fill: AnyShapeStyle(BankStyle.Colors.brand),
        height: BankStyle.Size.featureCompact)
    }
  }.padding()
}
