import SwiftUI

/// Зелёный баннер «Города»: выбор города, монетки, праздничная иллюстрация и кнопка «Подробности».
struct BankCityHero: View {
  @Binding var city: String
  let cities: [String]
  let coins: Int
  let onDetails: () -> Void
  var body: some View {
    VStack(spacing: BankStyle.Spacing.medium) {
      HStack {
        Menu {
          Picker("Город", selection: $city) {
            ForEach(cities, id: \.self) { Text($0) }
          }
        } label: {
          HStack(spacing: BankStyle.Spacing.tiny) {
            Text(city).font(BankStyle.Typography.cardTitle)
            Image(systemName: "chevron.down").font(BankStyle.Typography.label.bold())
          }.foregroundStyle(.white)
        }
        Spacer()
        HStack(spacing: BankStyle.Spacing.tiny) {
          Image(systemName: "dollarsign.circle.fill").foregroundStyle(BankStyle.Colors.brand)
          Text(coins.formatted()).font(BankStyle.Typography.body.bold()).foregroundStyle(.white)
        }
        .padding(.horizontal, BankStyle.Spacing.small + 2)
        .padding(.vertical, BankStyle.Spacing.tiny + 1)
        .background(.white.opacity(0.18), in: .capsule)
        .accessibilityLabel("Монеты: \(coins)")
      }
      illustration
      Text("Дарим тысячи ценных призов каждые 2 недели")
        .font(.title2.bold()).foregroundStyle(.white).multilineTextAlignment(.center)
      Button("Подробности", action: onDetails)
        .font(BankStyle.Typography.label.weight(.semibold)).foregroundStyle(.black)
        .padding(.horizontal, BankStyle.Spacing.page)
        .frame(minHeight: BankStyle.Size.compactButton)
        .background(.white, in: .capsule)
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.page)
    .frame(maxWidth: .infinity)
    .background(
      LinearGradient(colors: BankStyle.Colors.cityHero, startPoint: .top, endPoint: .bottom),
      ignoresSafeAreaEdges: .top)
  }
  private var illustration: some View {
    ZStack {
      Image(systemName: "headphones").resizable().scaledToFit().frame(width: 150)
        .foregroundStyle(.white.opacity(0.85)).rotationEffect(.degrees(-8))
      Image(systemName: "ticket.fill").resizable().scaledToFit().frame(width: 70)
        .foregroundStyle(BankStyle.Colors.brand).rotationEffect(.degrees(-20)).offset(x: -10, y: -14)
      Image(systemName: "gamecontroller.fill").resizable().scaledToFit().frame(width: 92)
        .foregroundStyle(.white).rotationEffect(.degrees(12)).offset(x: 86, y: -8)
      Image(systemName: "gift.fill").resizable().scaledToFit().frame(width: 58)
        .symbolRenderingMode(.palette).foregroundStyle(BankStyle.Colors.brand, .red)
        .offset(x: -100, y: 34)
      ForEach(sparkles.indices, id: \.self) { index in
        Image(systemName: "snowflake").font(BankStyle.Typography.label)
          .foregroundStyle(.white.opacity(0.5)).offset(sparkles[index])
      }
    }
    .frame(height: BankStyle.Size.featureRegular)
    .scaleEffect(0.85)
    .accessibilityHidden(true)
  }
  private let sparkles: [CGSize] = [
    CGSize(width: -150, height: -60), CGSize(width: 140, height: -70),
    CGSize(width: 150, height: 60), CGSize(width: -60, height: 70),
  ]
}

#Preview {
  BankCityHero(city: .constant("Москва"), cities: ["Москва"], coins: 0) {}
}
