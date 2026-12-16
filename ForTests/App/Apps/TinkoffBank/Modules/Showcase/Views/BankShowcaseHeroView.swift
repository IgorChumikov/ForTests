import SwiftUI

/// Тёмный промо-баннер «Витрины» с подарочной иллюстрацией и жёлтой кнопкой.
struct BankShowcaseHero: View {
  let service: BankService
  let onSearch: () -> Void
  let onSelect: () -> Void
  var body: some View {
    VStack(spacing: BankStyle.Spacing.medium) {
      HStack {
        Spacer()
        Button("Поиск", systemImage: "magnifyingglass", action: onSearch)
          .labelStyle(.iconOnly).font(.title3).foregroundStyle(.white)
          .frame(minWidth: BankStyle.Size.navigationBar, minHeight: BankStyle.Size.navigationBar)
      }
      ZStack {
        BankIllustration(
          symbol: "gift.fill", primary: BankStyle.Colors.brand, secondary: Color(white: 0.75),
          size: BankStyle.Size.featureCompact, showsPedestal: false)
        Image(systemName: "heart.fill").font(.largeTitle).foregroundStyle(BankStyle.Colors.brand)
          .offset(x: BankStyle.Size.featureCompact * 0.25, y: BankStyle.Size.featureCompact * 0.42)
        Image(systemName: "creditcard.fill").font(.largeTitle).foregroundStyle(.red)
          .rotationEffect(.degrees(-24))
          .offset(x: -BankStyle.Size.featureCompact * 0.5, y: -BankStyle.Size.featureCompact * 0.1)
      }
      .accessibilityHidden(true)
      Text("Когда хочется порадовать близких").font(.title2.bold()).foregroundStyle(.white)
        .multilineTextAlignment(.center)
      Text(service.subtitle ?? "").font(BankStyle.Typography.body)
        .foregroundStyle(BankStyle.Colors.secondaryOnDark).multilineTextAlignment(.center)
      Button("Выбрать подарок", action: onSelect).buttonStyle(.bankPrimaryCompact)
    }
    .padding(.horizontal, BankStyle.Spacing.page * 2)
    .padding(.bottom, BankStyle.Spacing.page + BankStyle.CornerRadius.sheet)
    .frame(maxWidth: .infinity)
    .background(
      LinearGradient(colors: BankStyle.Colors.showcaseHero, startPoint: .bottom, endPoint: .top),
      ignoresSafeAreaEdges: .top)
  }
}

#Preview {
  BankShowcaseHero(service: ShowcaseViewModel().gift) {} onSelect: {}
}
