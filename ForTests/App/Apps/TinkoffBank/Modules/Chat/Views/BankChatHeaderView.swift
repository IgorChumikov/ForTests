import SwiftUI

/// Шапка чата: аватар ассистента, название, статус и кнопки звонков.
struct BankChatHeader: View {
  var title = "Поддержка"
  var status = "Мы рядом 24/7"
  let onCall: () -> Void
  let onVideo: () -> Void
  var body: some View {
    HStack(spacing: BankStyle.Spacing.small + 2) {
      BankAssistantAvatar()
      VStack(alignment: .leading, spacing: 0) {
        Text(title).font(BankStyle.Typography.cardTitle)
        Text(status).font(BankStyle.Typography.caption).foregroundStyle(.secondary)
      }
      .accessibilityElement(children: .combine)
      .accessibilityAddTraits(.isHeader)
      Spacer()
      Group {
        Button("Позвонить", systemImage: "phone.fill", action: onCall)
        Button("Видеозвонок", systemImage: "video.fill", action: onVideo)
      }
      .labelStyle(.iconOnly).font(.title3).foregroundStyle(BankStyle.Colors.accent)
      .frame(minWidth: BankStyle.Size.navigationBar, minHeight: BankStyle.Size.navigationBar)
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.small)
    .background {
      Rectangle().fill(.bar).ignoresSafeArea(edges: .top)
        .overlay(alignment: .bottom) { Divider() }
    }
  }
}

#Preview {
  VStack {
    BankChatHeader {} onVideo: {}
    Spacer()
  }
}
