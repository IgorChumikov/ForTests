import SwiftUI

struct BankDetails: View {
  @Environment(BankViewModel.self) private var model
  var index = 0
  @State private var confirming = false
  var body: some View {
    @Bindable var model = model
    let account = model.accounts[index]
    ScrollView {
      VStack(spacing: 16) {
        BankPanel(fill: .indigo) {
          TextField("Название", text: $model.accounts[index].name).font(.headline)
          Text(account.balance.rubles).font(.largeTitle.bold())
          BankCarousel {
            ForEach(account.cards, id: \.self) { digits in
              Button {
                model.notice = "Карта •• " + digits
              } label: {
                BankCard(digits: digits, color: .teal).frame(width: 70)
              }
            }
            Button("Добавить", systemImage: "plus.circle.fill") { addCard() }.labelStyle(.iconOnly)
              .font(.title)
          }
        }.foregroundStyle(.white)
        BankActions(accountIndex: index)
        BankSummary(index: index)
        BankPanel {
          NavigationLink("Бонусы по счёту", destination: BankRewards()).font(.headline)
          BankCarousel {
            ForEach(["До 30%", "Категории месяца", "Партнёры"], id: \.self) { title in
              BankOffer(title: title, height: 120).frame(width: 135)
            }
          }
        }
        BankPanel {
          Toggle("Автопополнение", isOn: $model.accounts[index].autoDeposit)
          Text("Получать деньги").font(.headline)
          BankCarousel {
            ForEach(["Зарплата", "Пенсия", "Выплаты", "Пособия"], id: \.self) { name in
              BankTile(title: name, icon: "banknote") {
                model.notice = name + " · договор 0000\(index)"
              }.frame(width: 82)
            }
          }
          Picker("Куда зачислять кэшбэк", selection: $model.cashbackAccount) {
            ForEach(model.accounts) { Text($0.name).tag($0.id) }
          }
          Toggle("Округление покупок", isOn: $model.accounts[index].rounding)
          Button("Добавить карту для близких") { addCard() }
        }
        BankPanel {
          Text("Лимиты на снятие").font(.headline)
          ForEach([100000, 500000], id: \.self) { limit in
            Label(
              limit.rubles + (limit == 100000 ? " в других банках" : " в своих банкоматах"),
              systemImage: "gauge.with.dots.needle.67percent")
          }
          Button("Все лимиты") { model.notice = "Переводы до 1 000 000 ₽ за операцию" }
        }
        BankPanel {
          ShareLink(item: "Демо · Договор 0000\(index)") {
            Label("Реквизиты · 0000\(index)", systemImage: "square.and.arrow.up")
          }
          HStack {
            Button("QR-код") { model.sheet = .scan }
            Spacer()
            ShareLink(item: "https://example.com/demo/\(index)") { Text("Ссылка") }
          }
        }
        BankPanel {
          Text("Детали счёта").font(.headline)
          NavigationLink("Выписка по счёту") { BankHistory(filter: index) }
          Button("Тариф") { model.notice = "Обслуживание · 0 ₽ в месяц" }
          Button("Заказать справку") {
            model.notice = "Остаток на счёте · " + account.balance.rubles
          }
          Button("Услуги") { model.notice = "Уведомления подключены" }
          if !account.cards.isEmpty {
            Button(
              account.blocked ? "Разблокировать карту" : "Заблокировать карту", role: .destructive
            ) { confirming = true }
          }
        }
      }.padding()
    }.background(BankStyle.Colors.canvas).navigationTitle(
      account.name + " · " + account.balance.rubles
    ).navigationBarTitleDisplayMode(.inline)
      .confirmationDialog("Изменить статус карты?", isPresented: $confirming) {
        Button("Подтвердить") { model.accounts[index].blocked.toggle() }
      }
      .onAppear { model.selected = index }
  }
  func addCard() {
    if let number = (1000...9999).first(where: { !model.accounts[index].cards.contains(String($0)) }
    ) {
      model.accounts[index].cards.append(String(number))
    }
  }
}
#Preview("Светлая") { NavigationStack { BankDetails() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankDetails() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
