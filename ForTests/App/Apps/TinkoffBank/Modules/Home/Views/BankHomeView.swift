import SwiftUI

struct BankHome: View {
  @Environment(BankViewModel.self) private var model
  @State private var query = ""
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  var body: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.headerTop) {
        BankProfile(name: "Игорь", query: $query) { BankRewards() }
        if query.isEmpty {
          BankCarousel(spacing: BankStyle.Spacing.small) {
            ForEach(stories, id: \.title) { story in
              NavigationLink {
                ScrollView { BankExplore(shop: story.icon == "bag.fill") }.navigationTitle(
                  story.title)
              } label: {
                BankStory(title: story.title, image: story.image, icon: story.icon)
              }.buttonStyle(.plain)
            }
          }
          BankSummary()
          BankActions()
        }
        ForEach(
          model.accounts.filter {
            query.isEmpty
              ? (model.expanded || $0.id < 2) : $0.name.localizedCaseInsensitiveContains(query)
          }
        ) { account in
          NavigationLink {
            BankDetails(index: account.id)
          } label: {
            BankPanel {
              BankAccountRow(
                name: account.name, balance: account.balance.rubles, icon: account.icon,
                cards: account.cards, badge: account.id < 2 ? account.bonus.rubles : nil)
              if account.id == 2 {
                Label("Скоро доставим", systemImage: "shippingbox").font(.footnote).padding(10)
                  .frame(maxWidth: .infinity, alignment: .leading).background(
                    .yellow.opacity(0.22), in: .rect(cornerRadius: 12))
              }
            }
          }.buttonStyle(.plain)
        }
        if query.isEmpty {
          Button(
            model.expanded ? "Скрыть счета" : "Ещё счета",
            systemImage: model.expanded ? "eye.slash" : "eye"
          ) {
            withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) { model.expanded.toggle() }
          }.buttonStyle(
            .bordered)
          NavigationLink {
            BankDeposit()
          } label: {
            BankPanel {
              Label("Другие банки", systemImage: "building.columns").font(.headline)
              Text("Ваши счета и карты").font(.subheadline)
            }
          }.buttonStyle(.plain)
          BankOffers()
        } else if !model.accounts.contains(where: {
          $0.name.localizedCaseInsensitiveContains(query)
        }) {
          ContentUnavailableView.search(text: query)
        }
      }.padding(BankStyle.Spacing.inset)
    }.background(BankStyle.Colors.canvas).scrollDismissesKeyboard(.interactively)
      .toolbar(.hidden, for: .navigationBar)
  }
  private let stories = [
    (title: "Сервисы и продукты", image: "wallet.bifold.fill", icon: "creditcard.fill"),
    (title: "Ближайшие банкоматы", image: "map.fill", icon: "mappin.circle.fill"),
    (title: "Выходные в Париже", image: "mountain.2.fill", icon: "airplane"),
    (title: "Маршруты Рима", image: "building.columns.fill", icon: "map.fill"),
    (title: "Скидки недели", image: "gift.fill", icon: "bag.fill"),
  ]
}
#Preview("Светлая") { NavigationStack { BankHome() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankHome() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
