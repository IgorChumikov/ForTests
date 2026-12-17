import SwiftUI

/// Строка списка «Кому перевести»: круглый аватар, имя и номер телефона.
struct BankContactRowView: View {
  // MARK: - Constants

  private enum Constants {
    static let initialsScaleFactor: CGFloat = 0.7
  }

  // MARK: - Public Properties

  let title: String
  let subtitle: String
  var initials = ""
  var symbol: String?
  var color = Color(.systemGray4)

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .body) private var size = BankStyle.Size.thumbnail

  // MARK: - Body

  var body: some View {
    HStack(spacing: BankStyle.Spacing.page) {
      avatar
        .frame(width: size, height: size)
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(title.bankTranslated)
          .font(.body)
          .foregroundStyle(.primary)
          .lineLimit(1)
        Text(subtitle.bankTranslated)
          .font(BankStyle.Typography.body)
          .foregroundStyle(.secondary)
          .lineLimit(1)
      }
      Spacer(minLength: .zero)
    }
    .padding(.vertical, BankStyle.Spacing.small)
    .contentShape(.rect)
    .accessibilityElement(children: .combine)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var avatar: some View {
    if let symbol {
      Image(systemName: symbol)
        .font(.title3)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(color.gradient, in: .circle)
        .accessibilityHidden(true)
    } else {
      Text(initials)
        .font(.title3)
        .foregroundStyle(.white)
        .minimumScaleFactor(Constants.initialsScaleFactor)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(color, in: .circle)
        .accessibilityHidden(true)
    }
  }
}

// MARK: - Initialization

extension BankContactRowView {
  init(contact: BankContact) {
    self.init(
      title: contact.name,
      subtitle: contact.extraPhoneCount > 0
        ? String(localized: "\(contact.formattedPhone) и ещё \(contact.extraPhoneCount) номера")
        : contact.formattedPhone,
      initials: contact.initials,
      symbol: contact.symbol,
      color: contact.symbol == nil ? Color(.systemGray4) : contact.color
    )
  }
}

#Preview {
  VStack(spacing: .zero) {
    ForEach(BankContact.samples.prefix(5)) { BankContactRowView(contact: $0) }
  }
  .padding()
}
