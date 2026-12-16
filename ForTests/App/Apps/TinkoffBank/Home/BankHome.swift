import SwiftUI

struct BankHome: View {
  @Environment(BankViewModel.self) private var model
  @State private var query = ""
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  var body: some View {
    ScrollView {
      VStack(spacing: 16) {
        HStack {
          Image(systemName: "person.crop.circle.fill").font(.largeTitle).foregroundStyle(.teal)
          Text("Игорь").font(.title2.bold())
          Spacer()
          NavigationLink {
            BankRewards()
          } label: {
            Image(systemName: "gift.fill").font(.title2)
          }
        }
        TextField("Поиск по счетам", text: $query).textFieldStyle(.roundedBorder)
        if query.isEmpty {
          BankCarousel {
            ForEach(["Сервисы", "Банкоматы", "Открытия"], id: \.self) { title in
              NavigationLink {
                ScrollView { BankExplore() }.navigationTitle(title)
              } label: {
                VStack(alignment: .leading) {
                  Image(systemName: title == "Банкоматы" ? "map.fill" : "sparkles").font(.title2)
                  Text(title).font(.caption.bold())
                }.frame(width: 100, height: 84).background(
                  .indigo.gradient, in: .rect(cornerRadius: 20)
                ).foregroundStyle(.white)
              }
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
                cards: account.cards, badge: account.bonus > 0 ? account.bonus.rubles : nil)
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
          ) { withAnimation(reduceMotion ? nil : .snappy) { model.expanded.toggle() } }.buttonStyle(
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
      }.padding()
    }.background(BankStyle.Colors.canvas).scrollDismissesKeyboard(.interactively)
      .navigationTitle("Главная").navigationBarTitleDisplayMode(.inline).toolbarBackground(
        .visible, for: .navigationBar)
  }
}
#Preview("Светлая") { NavigationStack { BankHome() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankHome() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
