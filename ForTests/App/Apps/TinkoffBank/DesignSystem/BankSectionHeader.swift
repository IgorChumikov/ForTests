import SwiftUI

/// Заголовок секции внутри `BankPanel`: необязательная надпись капсом, заголовок и действие справа.
struct BankSectionHeader<Accessory: View>: View {
  let title: String
  var overline: String?
  @ViewBuilder var accessory: () -> Accessory
  var body: some View {
    HStack(alignment: .firstTextBaseline) {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        if let overline {
          Text(overline.uppercased()).font(BankStyle.Typography.overline).foregroundStyle(.secondary)
        }
        Text(title).font(BankStyle.Typography.heading).accessibilityAddTraits(.isHeader)
      }
      Spacer(minLength: BankStyle.Spacing.small)
      accessory().font(BankStyle.Typography.body.weight(.medium))
    }
  }
}

extension BankSectionHeader where Accessory == EmptyView {
  init(_ title: String, overline: String? = nil) {
    self.init(title: title, overline: overline) { EmptyView() }
  }
}

#Preview {
  BankPanel {
    BankSectionHeader(title: "Избранное") { Button("Все") {} }
    BankSectionHeader("Доставка из магазинов", overline: "Супермаркеты")
  }.padding()
}
