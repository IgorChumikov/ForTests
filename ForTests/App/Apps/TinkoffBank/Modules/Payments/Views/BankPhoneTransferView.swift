import SwiftUI

/// Панель «Перевод по телефону»: поле-кнопка и лента частых получателей.
struct BankPhoneTransferView: View {
  // MARK: - Public Properties

  let contacts: [BankContact]

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  var body: some View {
    BankPanelView {
      title
      phoneField
      BankCarouselView(spacing: BankStyle.Spacing.small) {
        ForEach(contacts) { contact in
          Button {
            bank.startTransfer(to: contact.name)
          } label: {
            BankContactAvatarView(contact: contact)
          }
          .buttonStyle(.plain)
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }

  // MARK: - UI Components

  private var title: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      Text("Перевод по телефону")
        .font(BankStyle.Typography.heading)
        .accessibilityAddTraits(.isHeader)
      Image(systemName: "bolt.horizontal.fill")
        .font(BankStyle.Typography.label)
        .foregroundStyle(BankStyle.Colors.decorPurple)
        .accessibilityHidden(true)
    }
  }

  private var phoneField: some View {
    Button {
      bank.startTransfer(to: nil)
    } label: {
      Text("Введите номер или имя")
        .font(BankStyle.Typography.body)
        .foregroundStyle(.secondary)
        .padding(.horizontal, BankStyle.Spacing.medium)
        .frame(maxWidth: .infinity, minHeight: BankStyle.Size.field, alignment: .leading)
        .background(BankStyle.Colors.canvas, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
        .contentShape(.rect)
    }
    .buttonStyle(.plain)
    .accessibilityLabel("Перевести по номеру телефона")
  }
}

#Preview {
  BankPhoneTransferView(contacts: BankContact.samples)
    .padding()
    .background(BankStyle.Colors.canvas)
    .environment(BankViewModel())
}
