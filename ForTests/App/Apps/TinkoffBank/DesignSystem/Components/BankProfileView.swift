import SwiftUI

/// Шапка главного экрана: профиль, бонусы и поиск.
struct BankProfileView<Destination: View, Profile: View>: View {
  // MARK: - Public Properties

  let name: String
  @Binding var query: String
  @ViewBuilder var destination: () -> Destination
  /// Экран профиля, открывается по нажатию на аватар и имя.
  @ViewBuilder var profileDestination: () -> Profile

  // MARK: - Body

  var body: some View {
    VStack(spacing: BankStyle.Spacing.small) {
      HStack(spacing: BankStyle.Spacing.small) {
        profile
        Spacer(minLength: BankStyle.Spacing.small)
        bonusesLink
      }
      BankSearchFieldView(text: $query)
    }
    .padding(.top, BankStyle.Spacing.headerTop)
  }

  // MARK: - UI Components

  private var profile: some View {
    NavigationLink(destination: profileDestination) {
      profileLabel
    }
    .buttonStyle(.plain)
  }

  private var profileLabel: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      BankAvatarView(size: BankStyle.Size.thumbnail)
        .padding(BankStyle.Spacing.tiny / 2)
        .overlay { Circle().stroke(BankStyle.Colors.pro, lineWidth: BankStyle.Spacing.tiny / 2) }
        .accessibilityHidden(true)
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: BankStyle.Spacing.tiny) {
          Text(name.bankTranslated).font(.title2.bold())
          Image(systemName: "chevron.right")
            .font(BankStyle.Typography.body.bold())
            .accessibilityHidden(true)
        }
        Text("PRO")
          .font(BankStyle.Typography.small.weight(.heavy))
          .padding(.horizontal, BankStyle.Spacing.small)
          .padding(.vertical, BankStyle.Spacing.tiny / 2)
          .foregroundStyle(.black)
          .background(BankStyle.Colors.pro, in: .capsule)
      }
    }
  }

  private var bonusesLink: some View {
    NavigationLink(destination: destination) {
      Image(systemName: "gift.fill")
        .font(.title3)
        .foregroundStyle(.white)
        .frame(width: BankStyle.Size.thumbnail, height: BankStyle.Size.thumbnail)
        .background(BankStyle.Colors.gift, in: .circle)
    }
    .accessibilityLabel("Бонусы")
  }
}

#Preview {
  NavigationStack {
    VStack(spacing: BankStyle.Spacing.page) {
      BankProfileView(name: "Игорь", query: .constant("")) {
        Text("Бонусы")
      } profileDestination: {
        Text("Профиль")
      }
    }
    .padding()
  }
}
