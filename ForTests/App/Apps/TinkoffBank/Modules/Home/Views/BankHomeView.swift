import SwiftUI

/// Вкладка «Главная»: профиль, сторис, сводка трат, быстрые действия и счета.
struct BankHomeView: View {
  // MARK: - Constants

  private enum Constants {
    static let userName = "Игорь"
    static let deliveryAccountID = 2
    static let deliveryFillOpacity = 0.22
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var query = ""

  private var isSearching: Bool { !query.isEmpty }

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.headerTop) {
        BankProfileView(name: Constants.userName, query: $query) {
          BankRewardsView()
        }
        if !isSearching {
          stories
          BankSummaryView()
          BankActionsView()
        }
        accounts
        if isSearching {
          emptySearchResult
        } else {
          expandButton
          otherBanksLink
          BankOffersView()
        }
      }
      .padding(BankStyle.Spacing.inset)
    }
    .background(BankStyle.Colors.canvas)
    .scrollDismissesKeyboard(.interactively)
    .toolbar(.hidden, for: .navigationBar)
  }

  // MARK: - UI Components

  private var stories: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small) {
      ForEach(BankStory.samples) { story in
        NavigationLink {
          ScrollView {
            BankExploreView(kind: story.isShopping ? .shopping : .travel)
          }
          .navigationTitle(story.title)
        } label: {
          BankStoryView(story: story)
        }
        .buttonStyle(.plain)
      }
    }
  }

  private var accounts: some View {
    ForEach(bank.visibleAccounts(matching: query)) { account in
      NavigationLink {
        BankDetailsView(accountID: account.id)
      } label: {
        accountPanel(for: account)
      }
      .buttonStyle(.plain)
    }
  }

  private var expandButton: some View {
    Button(
      bank.isAccountListExpanded ? "Скрыть счета" : "Ещё счета",
      systemImage: bank.isAccountListExpanded ? "eye.slash" : "eye"
    ) {
      withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
        bank.isAccountListExpanded.toggle()
      }
    }
    .buttonStyle(.bordered)
  }

  private var otherBanksLink: some View {
    NavigationLink {
      BankDepositView()
    } label: {
      BankPanelView {
        Label("Другие банки", systemImage: "building.columns")
          .font(BankStyle.Typography.cardTitle)
        Text("Ваши счета и карты")
          .font(BankStyle.Typography.body)
      }
    }
    .buttonStyle(.plain)
  }

  @ViewBuilder
  private var emptySearchResult: some View {
    if bank.visibleAccounts(matching: query).isEmpty {
      ContentUnavailableView.search(text: query)
    }
  }

  // MARK: - Private Methods

  private func accountPanel(for account: BankAccount) -> some View {
    BankPanelView {
      BankAccountRowView(
        name: account.name,
        balance: account.balance.rubles,
        icon: account.icon,
        cards: account.cards,
        badge: bank.showsBonusBadge(for: account) ? account.bonus.rubles : nil
      )
      if account.id == Constants.deliveryAccountID {
        Label("Скоро доставим", systemImage: "shippingbox")
          .font(BankStyle.Typography.label)
          .padding(BankStyle.Spacing.regular)
          .frame(maxWidth: .infinity, alignment: .leading)
          .background(
            .yellow.opacity(Constants.deliveryFillOpacity),
            in: .rect(cornerRadius: BankStyle.CornerRadius.tile)
          )
      }
    }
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
