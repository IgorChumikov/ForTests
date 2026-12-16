import SwiftUI

/// История операций с фильтрами по периоду, категории, счёту и поиском.
struct BankHistoryView: View {
  // MARK: - Constants

  private enum Constants {
    static let offerHeight: CGFloat = 80
    static let offerWidth: CGFloat = 210
    static let offers = [String(localized: "Рассрочка"), String(localized: "Налоговый вычет")]
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var filter: BankHistoryFilter
  @State private var selectedEntry: BankEntry?

  private var entries: [BankEntry] { bank.entries(matching: filter) }

  // MARK: - Initialization

  /// - Parameter accountID: Счёт, выбранный в фильтре изначально, или `nil` для всех.
  init(accountID: Int? = nil) {
    _filter = State(initialValue: BankHistoryFilter(accountID: accountID))
  }

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
        filters
        totals
        offers
        if entries.isEmpty {
          ContentUnavailableView.search(text: filter.query)
        }
        ForEach(entries) { entry in
          Button {
            selectedEntry = entry
          } label: {
            BankEntryRowView(entry: entry)
          }
          .buttonStyle(.plain)
        }
      }
      .padding()
    }
    .navigationTitle("Операции")
    .searchable(text: $filter.query)
    .sheet(item: $selectedEntry) { entry in
      entryDetail(entry)
    }
  }

  // MARK: - UI Components

  private var filters: some View {
    BankCarouselView {
      Button(filter.isTodayOnly ? "Сегодня" : "Весь период") { filter.isTodayOnly.toggle() }
      Picker("Категории", selection: $filter.category) {
        Text("Все").tag(String?.none)
        ForEach(bank.entryCategories, id: \.self) { Text($0).tag(Optional($0)) }
      }
      Picker("Счета", selection: $filter.accountID) {
        Text("Все счета").tag(Int?.none)
        ForEach(bank.accounts) { Text($0.name).tag(Optional($0.id)) }
      }
    }
    .buttonStyle(.bordered)
  }

  private var totals: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      totalPanel(title: "Траты", amounts: entries.filter { !$0.isIncome }.map { abs($0.amount) })
      totalPanel(title: "Доходы", amounts: entries.filter(\.isIncome).map(\.amount))
    }
  }

  private var offers: some View {
    BankCarouselView {
      ForEach(Constants.offers, id: \.self) { title in
        BankOfferView(title: title, height: Constants.offerHeight)
          .frame(width: Constants.offerWidth)
      }
    }
  }

  // MARK: - Private Methods

  private func totalPanel(title: LocalizedStringKey, amounts: [Int]) -> some View {
    BankPanelView {
      Text(title)
      Text(amounts.reduce(0, +).rubles)
        .font(BankStyle.Typography.cardTitle)
      BankMeterView(values: amounts.map(Double.init))
    }
  }

  private func entryDetail(_ entry: BankEntry) -> some View {
    BankPanelView {
      Text(entry.title)
        .font(.title.bold())
      Text(entry.amount.rubles)
      Text(entry.category)
      Text(bank.account(withID: entry.accountID)?.name ?? "")
      Text(entry.date, style: .date)
    }
    .padding()
    .presentationDetents([.medium])
  }
}

#Preview("Светлая") {
  NavigationStack { BankHistoryView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankHistoryView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
