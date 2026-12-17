import SwiftUI

/// Шапка чата: аватар ассистента, название, статус и кнопки звонков.
struct BankChatHeaderView: View {
  // MARK: - Public Properties

  var title = String(localized: "Поддержка")
  var status = String(localized: "Мы рядом 24/7")
  let onCall: () -> Void
  let onVideoCall: () -> Void

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.regular) {
      BankAssistantAvatarView()
      titles
      Spacer(minLength: .zero)
      callButtons
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .padding(.bottom, BankStyle.Spacing.small)
    .background {
      Rectangle()
        .fill(.bar)
        .ignoresSafeArea(edges: .top)
        .overlay(alignment: .bottom) { Divider() }
    }
  }

  // MARK: - UI Components

  private var titles: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Text(title.bankTranslated)
        .font(BankStyle.Typography.cardTitle)
      Text(status.bankTranslated)
        .font(BankStyle.Typography.caption)
        .foregroundStyle(.secondary)
    }
    .accessibilityElement(children: .combine)
    .accessibilityAddTraits(.isHeader)
  }

  private var callButtons: some View {
    HStack(spacing: .zero) {
      Button("Позвонить", systemImage: "phone.fill", action: onCall)
        .frame(minWidth: BankStyle.Size.navigationBar, minHeight: BankStyle.Size.navigationBar)
      Button("Видеозвонок", systemImage: "video.fill", action: onVideoCall)
        .frame(minWidth: BankStyle.Size.navigationBar, minHeight: BankStyle.Size.navigationBar)
    }
    .labelStyle(.iconOnly)
    .font(.title3)
    .foregroundStyle(BankStyle.Colors.accent)
  }
}

#Preview {
  VStack(spacing: .zero) {
    BankChatHeaderView {} onVideoCall: {}
    Spacer(minLength: .zero)
  }
}
