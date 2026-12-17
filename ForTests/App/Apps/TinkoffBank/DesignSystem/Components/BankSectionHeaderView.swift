import SwiftUI

/// Заголовок секции внутри панели: надпись капсом, заголовок и действие справа.
struct BankSectionHeaderView<Accessory: View>: View {
  // MARK: - Public Properties

  let title: String
  var overline: String?
  @ViewBuilder var accessory: () -> Accessory

  // MARK: - Body

  var body: some View {
    HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        if let overline {
          Text(overline.uppercased())
            .font(BankStyle.Typography.overline)
            .foregroundStyle(.secondary)
        }
        Text(title.bankTranslated)
          .font(BankStyle.Typography.heading)
          .accessibilityAddTraits(.isHeader)
      }
      Spacer(minLength: BankStyle.Spacing.small)
      accessory()
        .font(BankStyle.Typography.body.weight(.medium))
    }
  }
}

// MARK: - Initialization

extension BankSectionHeaderView where Accessory == EmptyView {
  init(_ title: String, overline: String? = nil) {
    self.init(title: title, overline: overline) { EmptyView() }
  }
}

#Preview {
  BankPanelView {
    BankSectionHeaderView(title: "Избранное") { Button("Все") {} }
    BankSectionHeaderView("Доставка из магазинов", overline: "Супермаркеты")
  }
  .padding()
}
