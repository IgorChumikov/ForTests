import SwiftUI

/// Экран «Кэшбэк и бонусы»: категории, предложения, бонус дня и приглашение друзей.
struct BankRewardsView: View {
  // MARK: - Constants

  private enum Constants {
    static let offerWidth: CGFloat = 145
    static let dailyFillOpacity = 0.16
    static let progressBeforeClaim = 0.2
    static let progressAfterClaim = 0.4
    static let allCategoriesTitle = "Все"
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var model = RewardsViewModel()

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
        categoryPicker
        offersPanel
        dailyBonusPanel
        BankOfferView(title: String(localized: "Карты и клубы"), icon: "person.2.fill", color: .teal)
        Text("Приглашайте друзей")
          .font(BankStyle.Typography.cardTitle)
        ShareLink(item: String(localized: "Попробуйте демо банка")) {
          Label("Поделиться", systemImage: "square.and.arrow.up")
        }
      }
      .padding()
    }
    .navigationTitle("Кэшбэк и бонусы")
    .searchable(text: $model.query)
  }

  // MARK: - UI Components

  private var categoryPicker: some View {
    BankCarouselView {
      categoryButton(title: Constants.allCategoriesTitle, category: nil)
      ForEach(model.categories, id: \.self) { category in
        categoryButton(title: category, category: category)
      }
    }
  }

  private var offersPanel: some View {
    BankPanelView {
      Text("Получайте больше выгоды")
        .font(BankStyle.Typography.cardTitle)
      if model.offers.isEmpty {
        Text("Нет предложений")
      }
      BankCarouselView {
        ForEach(model.offers, id: \.self) { title in
          BankOfferView(title: title)
            .frame(width: Constants.offerWidth)
        }
      }
    }
  }

  private var dailyBonusPanel: some View {
    BankPanelView(fill: .mint.opacity(Constants.dailyFillOpacity)) {
      Text("Кэшбэк дня")
        .font(.title2.bold())
      ProgressView(
        value: bank.isDailyBonusClaimed ? Constants.progressAfterClaim : Constants.progressBeforeClaim
      )
      Button(bank.isDailyBonusClaimed ? "До завтра!" : "Получить бонус") {
        bank.claimDailyBonus()
      }
      .disabled(bank.isDailyBonusClaimed)
    }
  }

  // MARK: - Private Methods

  private func categoryButton(title: String, category: String?) -> some View {
    Button(title) { model.selectedCategory = category }
      .buttonStyle(.bordered)
      .tint(model.selectedCategory == category ? .indigo : .secondary)
  }
}

#Preview("Светлая") {
  NavigationStack { BankRewardsView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankRewardsView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
