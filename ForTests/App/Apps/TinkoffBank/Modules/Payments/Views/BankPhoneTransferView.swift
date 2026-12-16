import SwiftUI

/// Панель «Перевод по телефону»: поле-кнопка и карусель частых получателей.
struct BankPhoneTransfer: View {
  @Environment(BankViewModel.self) private var bank
  let contacts: [BankContact]
  var body: some View {
    BankPanel {
      HStack(spacing: BankStyle.Spacing.compact) {
        Text("Перевод по телефону").font(BankStyle.Typography.heading)
          .accessibilityAddTraits(.isHeader)
        Image(systemName: "bolt.horizontal.fill").font(BankStyle.Typography.label)
          .foregroundStyle(BankStyle.Colors.decorPurple).accessibilityHidden(true)
      }
      Button { bank.transfer(to: nil) } label: {
        Text("Введите номер или имя").font(BankStyle.Typography.body).foregroundStyle(.secondary)
          .padding(.horizontal, BankStyle.Spacing.medium)
          .frame(maxWidth: .infinity, minHeight: BankStyle.Size.field, alignment: .leading)
          .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
          .contentShape(.rect)
      }
      .buttonStyle(.plain)
      .accessibilityLabel("Перевести по номеру телефона")
      BankCarousel(spacing: BankStyle.Spacing.small) {
        ForEach(contacts) { contact in
          Button { bank.transfer(to: contact.name) } label: { BankContactAvatar(contact: contact) }
            .buttonStyle(.plain)
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
    }
  }
}

#Preview {
  BankPhoneTransfer(contacts: PaymentsViewModel().contacts)
    .padding().background(BankStyle.Colors.canvas).environment(BankViewModel())
}
