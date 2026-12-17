import SwiftUI

/// Плитка профиля: иконка сверху, заголовок и подпись снизу.
///
/// `.panel` — белая карточка с тенью и простой иконкой («Безопасность», «Справки»),
/// `.inset` — серая плитка фиксированного размера с иконкой в круге («Документы», «Помощь»).
struct BankProfileTileView: View {
  // MARK: - Nested Types

  enum Style {
    case panel, inset
  }

  // MARK: - Constants

  private enum Constants {
    static let insetSize: CGFloat = 150
    static let iconCircle: CGFloat = 42
  }

  // MARK: - Public Properties

  let title: String
  var subtitle: String?
  let icon: String
  var tint = BankStyle.Colors.accent
  var style = Style.panel

  // MARK: - Body

  var body: some View {
    switch style {
    case .panel:
      BankPanelView {
        content
      }
    case .inset:
      content
        .padding(BankStyle.Spacing.medium)
        .frame(width: Constants.insetSize, height: Constants.insetSize, alignment: .topLeading)
        .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
    }
  }

  // MARK: - UI Components

  private var content: some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
      iconView
      Spacer(minLength: BankStyle.Spacing.medium)
      Text(title.bankTranslated)
        .font(style == .panel ? BankStyle.Typography.heading : BankStyle.Typography.cardTitle.weight(.medium))
        .lineLimit(2)
      if let subtitle {
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.body)
          .foregroundStyle(style == .panel ? .primary : .secondary)
          .lineLimit(2)
      }
    }
    .multilineTextAlignment(.leading)
    .frame(maxWidth: .infinity, alignment: .leading)
    .accessibilityElement(children: .combine)
  }

  @ViewBuilder
  private var iconView: some View {
    switch style {
    case .panel:
      Image(systemName: icon)
        .font(.title2)
        .foregroundStyle(tint)
        .accessibilityHidden(true)
    case .inset:
      Image(systemName: icon)
        .font(.title3)
        .foregroundStyle(.white)
        .frame(width: Constants.iconCircle, height: Constants.iconCircle)
        .background(tint, in: .circle)
        .accessibilityHidden(true)
    }
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankProfileTileView(title: "Безопасность", subtitle: "Все способы защиты денег", icon: "shield.fill")
    BankProfileTileView(
      title: "Паспорт РФ",
      icon: "person.text.rectangle.fill",
      tint: .pink,
      style: .inset
    )
  }
  .padding()
}
