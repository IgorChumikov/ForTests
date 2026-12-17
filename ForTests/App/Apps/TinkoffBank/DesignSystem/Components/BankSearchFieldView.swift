import SwiftUI

/// Строка поиска на сером контейнере с кнопкой очистки.
struct BankSearchFieldView: View {
  // MARK: - Public Properties

  var prompt = "Поиск"
  @Binding var text: String

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      Image(systemName: "magnifyingglass")
        .foregroundStyle(.secondary)
        .accessibilityHidden(true)
      TextField(prompt.bankTranslated, text: $text)
        .textFieldStyle(.plain)
        .submitLabel(.search)
      if !text.isEmpty {
        Button("Очистить", systemImage: "xmark.circle.fill") { text = "" }
          .labelStyle(.iconOnly)
          .foregroundStyle(.secondary)
      }
    }
    .font(BankStyle.Typography.body)
    .padding(.horizontal, BankStyle.Spacing.small)
    .frame(minHeight: BankStyle.Size.avatar)
    .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankSearchFieldView(text: .constant(""))
    BankSearchFieldView(text: .constant("ЖКХ"))
  }
  .padding()
}
