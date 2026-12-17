import SwiftUI

/// Зелёный баннер «Города»: выбор города, монеты, праздничная иллюстрация и «Подробности».
struct BankCityHeroView: View {
  // MARK: - Constants

  private enum Constants {
    static var title: String { String(localized: "Дарим тысячи ценных призов каждые 2 недели") }
    static let coinsFillOpacity = 0.18
    static let illustrationScale: CGFloat = 0.85
    static let snowflakeOpacity = 0.5
    static let headphonesOpacity = 0.85
    static let giftWidth: CGFloat = 58
    static let giftOffset = CGSize(width: -100, height: 34)
    static let snowflakeOffsets: [CGSize] = [
      CGSize(width: -150, height: -60),
      CGSize(width: 140, height: -70),
      CGSize(width: 150, height: 60),
      CGSize(width: -60, height: 70),
    ]
  }

  /// Положение и размер одного символа иллюстрации.
  private struct IllustrationItem {
    let symbol: String
    let width: CGFloat
    let rotation: Double
    let offset: CGSize
  }

  // MARK: - Public Properties

  @Binding var city: String
  let cities: [String]
  let coins: Int
  let onDetails: () -> Void

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.medium) {
      topBar
      illustration
      Text(Constants.title)
        .font(.title2.bold())
        .foregroundStyle(.white)
        .multilineTextAlignment(.center)
      Button("Подробности", action: onDetails)
        .font(BankStyle.Typography.label.weight(.semibold))
        .foregroundStyle(.black)
        .padding(.horizontal, BankStyle.Spacing.page)
        .frame(minHeight: BankStyle.Size.compactButton)
        .background(.white, in: .capsule)
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.page)
    .frame(maxWidth: .infinity)
    .background(
      LinearGradient(colors: BankStyle.Colors.cityHero, startPoint: .top, endPoint: .bottom)
    )
  }

  // MARK: - UI Components

  private var topBar: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      cityPicker
      Spacer(minLength: .zero)
      coinsBadge
    }
  }

  private var cityPicker: some View {
    Menu {
      Picker("Город", selection: $city) {
        ForEach(cities, id: \.self) { Text($0) }
      }
    } label: {
      HStack(spacing: BankStyle.Spacing.tiny) {
        Text(city.bankTranslated)
          .font(BankStyle.Typography.cardTitle)
        Image(systemName: "chevron.down")
          .font(BankStyle.Typography.label.bold())
      }
      .foregroundStyle(.white)
    }
  }

  private var coinsBadge: some View {
    HStack(spacing: BankStyle.Spacing.tiny) {
      Image(systemName: "dollarsign.circle.fill")
        .foregroundStyle(BankStyle.Colors.brand)
      Text(coins.formatted())
        .font(BankStyle.Typography.body.bold())
        .foregroundStyle(.white)
    }
    .padding(.horizontal, BankStyle.Spacing.regular)
    .padding(.vertical, BankStyle.Spacing.tiny)
    .background(.white.opacity(Constants.coinsFillOpacity), in: .capsule)
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("Монеты: \(coins)")
  }

  private var illustration: some View {
    ZStack {
      illustrationSymbol(
        IllustrationItem(symbol: "headphones", width: 150, rotation: -8, offset: .zero),
        style: .white.opacity(Constants.headphonesOpacity)
      )
      illustrationSymbol(
        IllustrationItem(
          symbol: "ticket.fill", width: 70, rotation: -20, offset: CGSize(width: -10, height: -14)
        ),
        style: BankStyle.Colors.brand
      )
      illustrationSymbol(
        IllustrationItem(
          symbol: "gamecontroller.fill", width: 92, rotation: 12, offset: CGSize(width: 86, height: -8)
        ),
        style: .white
      )
      gift
      ForEach(Constants.snowflakeOffsets.indices, id: \.self) { index in
        Image(systemName: "snowflake")
          .font(BankStyle.Typography.label)
          .foregroundStyle(.white.opacity(Constants.snowflakeOpacity))
          .offset(Constants.snowflakeOffsets[index])
      }
    }
    .frame(height: BankStyle.Size.featureRegular)
    .scaleEffect(Constants.illustrationScale)
    .accessibilityHidden(true)
  }

  private var gift: some View {
    Image(systemName: "gift.fill")
      .resizable()
      .scaledToFit()
      .frame(width: Constants.giftWidth)
      .symbolRenderingMode(.palette)
      .foregroundStyle(BankStyle.Colors.brand, .red)
      .offset(Constants.giftOffset)
  }

  // MARK: - Private Methods

  private func illustrationSymbol(_ item: IllustrationItem, style: some ShapeStyle) -> some View {
    Image(systemName: item.symbol)
      .resizable()
      .scaledToFit()
      .frame(width: item.width)
      .foregroundStyle(style)
      .rotationEffect(.degrees(item.rotation))
      .offset(item.offset)
  }
}

#Preview {
  BankCityHeroView(city: .constant("Москва"), cities: ["Москва"], coins: 0) {}
}
