import SwiftUI

/// Шапка главного экрана: профиль, метка демо-бренда, бонусы и поиск.
struct BankProfileView<Destination: View>: View {
  // MARK: - Public Properties

  let name: String
  @Binding var query: String
  @ViewBuilder var destination: () -> Destination

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.small) {
      HStack(spacing: BankStyle.Spacing.small) {
        profile
        Spacer(minLength: BankStyle.Spacing.small)
        brandBadge
        bonusesLink
      }
      BankSearchFieldView(text: $query)
    }
    .padding(.top, BankStyle.Spacing.headerTop)
  }

  // MARK: - UI Components

  private var profile: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Image(systemName: "person.crop.circle.fill")
        .font(.title)
        .foregroundStyle(BankStyle.Colors.accent)
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: BankStyle.Spacing.tiny) {
          Text(name).font(BankStyle.Typography.cardTitle)
          Image(systemName: "chevron.right")
            .font(BankStyle.Typography.small)
            .accessibilityHidden(true)
        }
        Text("PRO")
          .font(BankStyle.Typography.micro)
          .padding(.horizontal, BankStyle.Spacing.compact)
          .foregroundStyle(.black)
          .background(BankStyle.Colors.pro, in: .capsule)
      }
    }
  }

  private var brandBadge: some View {
    Text("БАНК · ДЕМО")
      .font(BankStyle.Typography.small.bold())
      .padding(.horizontal, BankStyle.Spacing.medium)
      .padding(.vertical, BankStyle.Spacing.tiny)
      .foregroundStyle(.black)
      .background(BankStyle.Colors.brand, in: .capsule)
  }

  private var bonusesLink: some View {
    NavigationLink(destination: destination) {
      Image(systemName: "gift.fill")
        .foregroundStyle(.white)
        .frame(width: BankStyle.Size.avatar, height: BankStyle.Size.avatar)
        .background(BankStyle.Colors.gift, in: .circle)
    }
    .accessibilityLabel("Бонусы")
  }
}

#Preview {
  NavigationStack {
    VStack(spacing: BankStyle.Spacing.page) {
      BankProfileView(name: "Игорь", query: .constant("")) { Text("Бонусы") }
      BankProfileView(name: "Игорь", query: .constant("Счёт")) { Text("Бонусы") }
    }
    .padding()
  }
}
