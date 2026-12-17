import SwiftUI

/// Крупная карта: баланс счёта, последние цифры, тип карты и отметка о блокировке или заморозке.
struct BankCardFaceView: View {
  // MARK: - Constants

  private enum Constants {
    static let shadowRadius: CGFloat = 16
    static let shadowOffset: CGFloat = 8
    static let shadowOpacity = 0.18
    static let stateOverlayOpacity = 0.45
    static let frozenTint = Color(red: 0.72, green: 0.86, blue: 1)
  }

  // MARK: - Public Properties

  let digits: String
  let balance: String
  var settings = BankCardSettings()

  // MARK: - Body

  var body: some View {
    BankCardView(digits: digits, cornerRadius: BankStyle.CornerRadius.sheet, showsDigits: false)
      .overlay { stateOverlay }
      .overlay(alignment: .topLeading) {
        Text(balance)
          .font(.title2.bold().monospacedDigit())
          .padding(BankStyle.Spacing.page)
      }
      .overlay(alignment: .bottomLeading) {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
          Text("• \(digits)")
            .font(BankStyle.Typography.body.weight(.semibold).monospacedDigit())
          Text("Дебетовая карта")
            .font(BankStyle.Typography.body.weight(.semibold))
            .lineLimit(1)
        }
        .padding(BankStyle.Spacing.page)
      }
      .foregroundStyle(.white)
      .shadow(
        color: .black.opacity(Constants.shadowOpacity),
        radius: Constants.shadowRadius,
        y: Constants.shadowOffset
      )
      .accessibilityElement(children: .ignore)
      .accessibilityLabel(accessibilityText)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var stateOverlay: some View {
    let shape = RoundedRectangle(cornerRadius: BankStyle.CornerRadius.sheet)
    if settings.isBlocked {
      shape
        .fill(.black.opacity(Constants.stateOverlayOpacity))
        .overlay { stateSymbol("lock.fill") }
    } else if settings.isFrozen {
      shape
        .fill(Constants.frozenTint.opacity(Constants.stateOverlayOpacity))
        .overlay { stateSymbol("snowflake") }
    }
  }

  // MARK: - Private Methods

  private func stateSymbol(_ name: String) -> some View {
    Image(systemName: name)
      .font(.largeTitle.bold())
      .foregroundStyle(.white)
  }

  private var accessibilityText: String {
    var parts = [String(localized: "Карта \(digits)"), balance]
    if settings.isBlocked {
      parts.append(String(localized: "заблокирована"))
    } else if settings.isFrozen {
      parts.append(String(localized: "заморожена"))
    }
    return parts.joined(separator: ", ")
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankCardFaceView(digits: "1906", balance: "5 000 ₽")
    BankCardFaceView(digits: "1184", balance: "5 000 ₽", settings: BankCardSettings(isFrozen: true))
  }
  .frame(width: 230)
  .padding()
}
