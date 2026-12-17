import SwiftUI

/// История операций: фильтры по периоду, категории и счёту, итоги, предложения и список по дням.
struct BankHistoryView: View {
  // MARK: - Constants

  private enum Constants {
    static let badgeSize: CGFloat = 30
    static let badgeOverlap: CGFloat = 10
    static let badgeBorder: CGFloat = 2
    /// Прокрутка, после которой заголовок переезжает в навигационную панель.
    static let titleCollapseOffset: CGFloat = 40
    static let amountScaleFactor: CGFloat = 0.8
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var filter: BankHistoryFilter
  @State private var selectedEntry: BankEntry?
  @State private var isSearchVisible = false
  @State private var isTitleCollapsed = false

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
        header
        if isSearchVisible {
          BankSearchFieldView(text: $filter.query)
            .transition(.opacity.combined(with: .move(edge: .top)))
        }
        filters
        totals
        offers
        if entries.isEmpty {
          ContentUnavailableView.search(text: filter.query)
        }
        ForEach(bank.entryDays(matching: filter)) { day in
          daySection(day)
        }
      }
      .padding(.horizontal, BankStyle.Spacing.page)
      .padding(.bottom, BankStyle.Spacing.page)
    }
    .background(BankStyle.Colors.page)
    .onScrollGeometryChange(for: Bool.self) { geometry in
      geometry.contentOffset.y + geometry.contentInsets.top > Constants.titleCollapseOffset
    } action: { _, isCollapsed in
      isTitleCollapsed = isCollapsed
    }
    .navigationTitle(isTitleCollapsed ? String(localized: "Операции") : "")
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
    .toolbar { toolbarButtons }
    .sheet(item: $selectedEntry) { entry in
      entryDetail(entry)
    }
  }

  // MARK: - UI Components

  private var header: some View {
    HStack(spacing: BankStyle.Spacing.medium) {
      Text("Операции")
        .font(.largeTitle.bold())
      statusBadge
    }
  }

  /// Значки подписки и проверенного клиента рядом с заголовком.
  private var statusBadge: some View {
    HStack(spacing: -Constants.badgeOverlap) {
      badge(icon: "crown.fill", fill: BankStyle.Colors.brand, glyph: .black)
      badge(icon: "checkmark", fill: BankStyle.Colors.positive, glyph: .white)
    }
    .accessibilityHidden(true)
  }

  @ToolbarContentBuilder
  private var toolbarButtons: some ToolbarContent {
    ToolbarItemGroup(placement: .topBarTrailing) {
      Button("Поиск", systemImage: "magnifyingglass") {
        withAnimation(BankStyle.Motion.expand) { isSearchVisible.toggle() }
        if !isSearchVisible { filter.query = "" }
      }
      Button("Настройки", systemImage: "gearshape.fill") {
        bank.showUnavailable()
      }
    }
  }

  private var filters: some View {
    BankCarouselView(spacing: BankStyle.Spacing.small) {
      BankMenuChipView(title: bank.title(for: filter.period)) {
        Picker("Период", selection: $filter.period) {
          ForEach(BankHistoryPeriod.allCases, id: \.self) { period in
            Text(bank.title(for: period)).tag(period)
          }
        }
      }
      BankMenuChipView(title: filter.category ?? String(localized: "Категории")) {
        Picker("Категории", selection: $filter.category) {
          Text("Все категории").tag(String?.none)
          ForEach(bank.entryCategories, id: \.self) { Text($0).tag(Optional($0)) }
        }
      }
      BankMenuChipView(title: accountFilterTitle) {
        Picker("Счета и карты", selection: $filter.accountID) {
          Text("Все счета и карты").tag(Int?.none)
          ForEach(bank.accounts) { Text($0.name.bankTranslated).tag(Optional($0.id)) }
        }
      }
    }
    .bankBleed(BankStyle.Spacing.page)
  }

  private var accountFilterTitle: String {
    filter.accountID.flatMap { bank.account(withID: $0)?.name } ?? String(localized: "Счета и карты")
  }

  private var totals: some View {
    HStack(spacing: BankStyle.Spacing.page) {
      totalPanel(
        title: "Траты",
        amounts: bank.totalsByCategory(of: entries, isIncome: false),
        colors: BankStyle.Colors.chart
      )
      totalPanel(
        title: "Доходы",
        amounts: bank.totalsByCategory(of: entries, isIncome: true),
        colors: BankStyle.Colors.incomeChart
      )
    }
  }

  private var offers: some View {
    let installments = bank.installmentCandidates(in: entries)
    let installmentTotal = installments.reduce(0) { $0 + abs($1.amount) }
    return BankCarouselView {
      if !installments.isEmpty {
        BankHistoryOfferView(
          title: String(localized: "Доступна рассрочка"),
          subtitle: String(localized: "Для \(installments.count) операций на сумму \(installmentTotal.rubles)"),
          icon: "chart.pie.fill"
        )
      }
      BankHistoryOfferView(
        title: String(localized: "Налоговый вычет"),
        subtitle: String(localized: "Верните до 13% от расходов на лечение и обучение"),
        icon: "rublesign.square.fill"
      )
    }
    .bankBleed(BankStyle.Spacing.page)
  }

  // MARK: - Private Methods

  private func badge(icon: String, fill: Color, glyph: Color) -> some View {
    Image(systemName: icon)
      .font(BankStyle.Typography.label.bold())
      .foregroundStyle(glyph)
      .frame(width: Constants.badgeSize, height: Constants.badgeSize)
      .background(fill, in: .circle)
      .overlay(Circle().stroke(BankStyle.Colors.page, lineWidth: Constants.badgeBorder))
  }

  private func totalPanel(title: LocalizedStringKey, amounts: [Int], colors: [Color]) -> some View {
    BankPanelView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.tiny) {
        Text(amounts.reduce(0, +).rubles)
          .font(BankStyle.Typography.heading)
          .lineLimit(1)
          .minimumScaleFactor(Constants.amountScaleFactor)
        Text(title)
          .font(BankStyle.Typography.body)
      }
      BankMeterView(values: amounts.map(Double.init), colors: colors)
    }
  }

  private func daySection(_ day: BankEntryDay) -> some View {
    VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
      HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
        Text(bank.title(for: day))
          .font(.title2.bold())
        Spacer(minLength: .zero)
        Text(day.total.signedRubles.bankTranslated)
          .font(.title3)
          .foregroundStyle(.tertiary)
      }
      .padding(.top, BankStyle.Spacing.page)
      .accessibilityElement(children: .combine)
      ForEach(day.entries) { entry in
        Button {
          selectedEntry = entry
        } label: {
          BankEntryRowView(
            entry: entry,
            accountName: bank.account(withID: entry.accountID)?.name ?? "",
            targetAccountName: entry.targetAccountID.flatMap { bank.account(withID: $0)?.name }
          )
        }
        .buttonStyle(.plain)
      }
    }
  }

  private func entryDetail(_ entry: BankEntry) -> some View {
    BankPanelView {
      Text(entry.title.bankTranslated)
        .font(.title.bold())
      Text(entry.formattedAmount)
      Text(entry.category.bankTranslated)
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
