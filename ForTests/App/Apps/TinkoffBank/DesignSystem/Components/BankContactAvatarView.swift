import SwiftUI

/// Аватар контакта с именем под ним и меткой клиента банка.
struct BankContactAvatarView: View {
  // MARK: - Constants

  private enum Constants {
    static let badgeBorderWidth: CGFloat = 2
    static let initialFillOpacity = 0.55
    static let nameLineLimit = 2
  }

  // MARK: - Public Properties

  let contact: BankContact

  // MARK: - Private Properties

  @ScaledMetric(relativeTo: .caption) private var size = BankStyle.Size.contact

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.compact) {
      avatar
        .frame(width: size, height: size)
        .overlay(alignment: .bottomTrailing) { clientBadge }
      Text(contact.name.bankTranslated)
        .font(BankStyle.Typography.caption)
        .foregroundStyle(.primary)
        .multilineTextAlignment(.center)
        .lineLimit(Constants.nameLineLimit, reservesSpace: true)
    }
    .frame(width: size + BankStyle.Spacing.medium)
    .accessibilityElement(children: .combine)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var avatar: some View {
    if let symbol = contact.symbol {
      Image(systemName: symbol)
        .font(.title2)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(contact.color.gradient, in: .circle)
    } else {
      Text(contact.initial)
        .font(.title2.weight(.medium))
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(contact.color.opacity(Constants.initialFillOpacity), in: .circle)
    }
  }

  @ViewBuilder
  private var clientBadge: some View {
    if contact.isClient {
      Circle()
        .fill(BankStyle.Colors.brand)
        .frame(width: BankStyle.Size.contactBadge, height: BankStyle.Size.contactBadge)
        .overlay(Circle().stroke(BankStyle.Colors.surface, lineWidth: Constants.badgeBorderWidth))
        .accessibilityHidden(true)
    }
  }
}

#Preview {
  HStack(alignment: .top, spacing: BankStyle.Spacing.small) {
    ForEach(BankContact.samples.prefix(5)) { BankContactAvatarView(contact: $0) }
  }
  .padding()
}
