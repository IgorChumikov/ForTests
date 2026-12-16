import SwiftUI

/// Строка поиска на сером контейнере: используется на главной, в «Платежах» и «Городе».
struct BankSearchField: View {
  var prompt = "Поиск"
  @Binding var text: String
  var body: some View {
    HStack(spacing: BankStyle.Spacing.compact) {
      Image(systemName: "magnifyingglass").foregroundStyle(.secondary).accessibilityHidden(true)
      TextField(prompt, text: $text).textFieldStyle(.plain).submitLabel(.search)
      if !text.isEmpty {
        Button("Очистить", systemImage: "xmark.circle.fill") { text = "" }
          .labelStyle(.iconOnly).foregroundStyle(.secondary)
      }
    }
    .font(BankStyle.Typography.body)
    .padding(.horizontal, BankStyle.Spacing.small)
    .frame(minHeight: BankStyle.Spacing.avatar)
    .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.tile))
  }
}

#Preview {
  VStack {
    BankSearchField(text: .constant(""))
    BankSearchField(text: .constant("ЖКХ"))
  }.padding()
}
