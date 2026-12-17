import SwiftUI

/// Вкладка «Главная»: профиль, сторис, сводка трат, быстрые действия, счета и подборки.
struct BankHomeView: View {
  // MARK: - Constants

  private enum Constants {
    static let userName = "Игорь"
    static let deliveryAccountID = 2
    static let deliveryFillOpacity = 0.3
    static let mobilePhone = BankContact.format(phone: "977 214 63 08")
    static let mobileIcon = "simcard.fill"
    static let otherBanksIcon = "building.columns.fill"
    static let otherBanksBadge = "checkmark.circle.fill"
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var query = ""

  private var isSearching: Bool { !query.isEmpty }

  // MARK: - Body

  var body: some View {
    BankCollapsingScrollView(threshold: BankStyle.Size.collapse * 2) {
      VStack(spacing: BankStyle.Spacing.headerTop) {
        BankProfileView(name: Constants.userName, query: $query) {
          BankRewardsView()
        } profileDestination: {
          BankUserProfileView(name: Constants.userName)
        }
        if isSearching {
          accounts(bank.visibleAccounts(matching: query))
          emptySearchResult
        } else {
          stories
          BankSummaryView()
          BankActionsView()
          accounts(bank.primaryAccounts)
          mobileRow
          expandButton
          if bank.isAccountListExpanded {
            accounts(bank.hiddenAccounts)
          }
          otherBanksLink
          BankOffersView()
        }
      }
      .padding(BankStyle.Spacing.page)
    } bar: {
      BankNavigationBarView(title: String(localized: "Главная")) {
        NavigationLink {
          BankRewardsView()
        } label: {
          Image(systemName: "gift.fill")
            .font(.title2)
            .foregroundStyle(BankStyle.Colors.accent)
        }
        .accessibilityLabel("Бонусы")
      }
    }
  }

  // MARK: - UI Components

  private var stories: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small) {
      ForEach(BankStory.samples) { story in
        NavigationLink {
          ScrollView {
            BankExploreView(kind: story.isShopping ? .shopping : .travel)
              .padding(.vertical, BankStyle.Spacing.page)
          }
          .background(BankStyle.Colors.canvas)
          .navigationTitle(story.title)
        } label: {
          BankStoryView(story: story)
        }
        .buttonStyle(.plain)
      }
    }
  }

  private var mobileRow: some View {
    Button {
      bank.alertMessage = String(localized: "Демо: мобильная связь недоступна")
    } label: {
      BankPanelView {
        BankAccountRowView(
          name: String(localized: "Мобильная связь"),
          balance: Constants.mobilePhone,
          icon: Constants.mobileIcon,
          cards: []
        )
      }
    }
    .buttonStyle(.plain)
  }

  private var expandButton: some View {
    Button {
      withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
        bank.isAccountListExpanded.toggle()
      }
    } label: {
      Label(
        bank.isAccountListExpanded ? "Скрыть" : "Скрытые счета",
        systemImage: bank.isAccountListExpanded ? "eye.slash.fill" : "eye.fill"
      )
      .font(BankStyle.Typography.body.weight(.medium))
      .foregroundStyle(.primary)
      .padding(.horizontal, BankStyle.Spacing.page)
      .frame(minHeight: BankStyle.Size.compactButton)
      .background(BankStyle.Colors.inset, in: .capsule)
    }
    .buttonStyle(.plain)
  }

  private var otherBanksLink: some View {
    NavigationLink {
      BankDepositView()
    } label: {
      BankPanelView {
        HStack(spacing: BankStyle.Spacing.page) {
          otherBanksIcon
          VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
            Text("Другие банки")
              .font(BankStyle.Typography.heading)
            Text("Ваши счета и карты")
              .font(.body)
          }
          Spacer(minLength: .zero)
        }
      }
    }
    .buttonStyle(.plain)
  }

  private var otherBanksIcon: some View {
    Image(systemName: Constants.otherBanksIcon)
      .font(.title3)
      .foregroundStyle(.white)
      .frame(width: BankStyle.Size.thumbnail, height: BankStyle.Size.thumbnail)
      .background(Color(.systemGray3), in: .circle)
      .overlay(alignment: .bottomTrailing) {
        Image(systemName: Constants.otherBanksBadge)
          .font(BankStyle.Typography.body.bold())
          .foregroundStyle(.white, Color(.systemGray))
          .background(.white, in: .circle)
          .offset(x: BankStyle.Spacing.tiny, y: BankStyle.Spacing.tiny)
      }
      .accessibilityHidden(true)
  }

  @ViewBuilder
  private var emptySearchResult: some View {
    if bank.visibleAccounts(matching: query).isEmpty {
      ContentUnavailableView.search(text: query)
    }
  }

  // MARK: - Private Methods

  private func accounts(_ list: [BankAccount]) -> some View {
    ForEach(list) { account in
      NavigationLink {
        BankDetailsView(accountID: account.id)
      } label: {
        accountPanel(for: account)
      }
      .buttonStyle(.plain)
    }
  }

  private func accountPanel(for account: BankAccount) -> some View {
    BankPanelView {
      BankAccountRowView(
        name: account.name,
        balance: account.balance.rubles,
        icon: account.icon,
        cards: account.cards,
        badge: badge(for: account),
        isMuted: bank.hiddenAccounts.contains { $0.id == account.id },
        isVerified: account.isVerified,
        onCardTap: { bank.presentedSheet = .card(digits: $0) }
      )
      if account.id == Constants.deliveryAccountID {
        Text("Скоро доставим")
          .font(.body)
          .padding(BankStyle.Spacing.page)
          .frame(maxWidth: .infinity, alignment: .leading)
          .background(
            BankStyle.Colors.brand.opacity(Constants.deliveryFillOpacity),
            in: .rect(cornerRadius: BankStyle.CornerRadius.large)
          )
          .padding(.top, BankStyle.Spacing.small)
      }
    }
  }

  private func badge(for account: BankAccount) -> BankAccountRowView.Badge? {
    if bank.showsBonusBadge(for: account) {
      return .bonus(account.bonus.rubles)
    }
    if account.points > 0 {
      return .points(account.points.formatted())
    }
    return account.incomeText.map { .income($0) }
  }
}

#Preview("Светлая") {
  NavigationStack { BankHomeView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankHomeView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
