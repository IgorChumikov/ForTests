import SwiftUI

/// Лист карты: карусель карт, блокировка и заморозка, траты, реквизиты, лимит,
/// привязанный счёт, настройки и перевыпуск.
struct BankCardDetailsView: View {
  // MARK: - Constants

  private enum Constants {
    static let cardWidthRatio: CGFloat = 0.5
    static let inactiveCardScale: CGFloat = 0.82
    static let inactiveCardOpacity = 0.55
    static let designButtonSize: CGFloat = 46
    static let controlsHeight: CGFloat = 90
    static let fieldHeight: CGFloat = 58
    static let headerCardWidth: CGFloat = 42
    static let collapseThreshold: CGFloat = 260
    static let carouselPlaceholderHeight: CGFloat = 200
    static let carouselBottomPadding: CGFloat = 32
    static let limitOptions = [10_000, 30_000, 50_000, 100_000]
    static let concealedNumber = "••••  ••••  ••••  "
    static let concealedExpiry = "•• / ••"
    static let concealedCVC = "•••"
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.dismiss) private var dismiss
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var selectedDigits: String?
  @State private var carouselWidth: CGFloat = .zero
  @State private var isHeaderCollapsed = false
  @State private var isShowingRequisites = false
  @State private var isConfirmingBlock = false
  @State private var isChoosingLimit = false
  @State private var isConfirmingReissue = false

  private var digits: String { selectedDigits ?? bank.allCards.first ?? "" }
  private var settings: BankCardSettings { bank.settings(forCard: digits) }
  private var account: BankAccount? { bank.account(forCard: digits) }
  private var cardWidth: CGFloat { carouselWidth * Constants.cardWidthRatio }

  // MARK: - Initialization

  init(digits: String) {
    _selectedDigits = State(initialValue: digits)
  }

  // MARK: - Body

  var body: some View {
    NavigationStack {
      content
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
  }

  private var content: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        carousel
        if account != nil {
          VStack(spacing: BankStyle.Spacing.page) {
            controls
            operationsPanel
            requisitesPanel
            limitPanel
            accountPanel
            BankCardSettingsView(digits: digits)
            reissueButton
          }
          .padding(.horizontal, BankStyle.Spacing.page)
        }
      }
      .padding(.vertical, BankStyle.Spacing.page)
    }
    .onScrollGeometryChange(for: Bool.self) { geometry in
      geometry.contentOffset.y + geometry.contentInsets.top > Constants.collapseThreshold
    } action: { _, isPastThreshold in
      withAnimation(reduceMotion ? nil : BankStyle.Motion.fade) {
        isHeaderCollapsed = isPastThreshold
      }
    }
    .safeAreaInset(edge: .top, spacing: .zero) { header }
    .background(BankStyle.Colors.page)
    .overlay {
      if account == nil {
        ContentUnavailableView("Карта не найдена", systemImage: "creditcard.trianglebadge.exclamationmark")
      }
    }
    .confirmationDialog(
      settings.isBlocked ? "Разблокировать карту •• \(digits)?" : "Заблокировать карту •• \(digits)?",
      isPresented: $isConfirmingBlock,
      titleVisibility: .visible
    ) {
      Button(settings.isBlocked ? "Разблокировать" : "Заблокировать", role: .destructive) {
        bank.updateSettings(forCard: digits) { $0.isBlocked.toggle() }
      }
    } message: {
      if !settings.isBlocked {
        Text("Оплата и снятие наличных по карте будут недоступны")
      }
    }
    .confirmationDialog("Лимит трат в месяц", isPresented: $isChoosingLimit, titleVisibility: .visible) {
      ForEach(Constants.limitOptions, id: \.self) { limit in
        Button(limit.rubles) { bank.updateSettings(forCard: digits) { $0.monthlyLimit = limit } }
      }
      if settings.monthlyLimit != nil {
        Button("Снять лимит", role: .destructive) {
          bank.updateSettings(forCard: digits) { $0.monthlyLimit = nil }
        }
      }
    }
    .confirmationDialog(
      "Перевыпустить карту •• \(digits)?",
      isPresented: $isConfirmingReissue,
      titleVisibility: .visible
    ) {
      Button("Перевыпустить") { reissue() }
    } message: {
      Text("Старая карта перестанет работать, настройки перейдут на новую")
    }
  }

  // MARK: - Header

  private var header: some View {
    ZStack {
      if isHeaderCollapsed {
        BankCardView(digits: digits)
          .frame(width: Constants.headerCardWidth)
          .transition(.opacity)
          .accessibilityHidden(true)
      }
      HStack(spacing: .zero) {
        Button("Закрыть") { dismiss() }
          .font(.body)
        Spacer(minLength: .zero)
      }
    }
    .padding(.horizontal, BankStyle.Spacing.page)
    .frame(minHeight: BankStyle.Size.navigationBar)
    .padding(.vertical, BankStyle.Spacing.small)
    .background(BankStyle.Colors.page)
  }

  // MARK: - Carousel

  /// Карусель строится после замера ширины, иначе начальная позиция не применится
  /// и вместо нажатой карты окажется первая.
  private var carousel: some View {
    Group {
      if carouselWidth > .zero {
        cardsScroll
      } else {
        Color.clear
          .frame(height: Constants.carouselPlaceholderHeight)
      }
    }
    .frame(maxWidth: .infinity)
    .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { carouselWidth = $0 }
  }

  private var cardsScroll: some View {
    ScrollViewReader { proxy in
      cardsScrollContent
        .onAppear { proxy.scrollTo(selectedDigits, anchor: .center) }
    }
  }

  private var cardsScrollContent: some View {
    ScrollView(.horizontal) {
      LazyHStack(spacing: BankStyle.Spacing.page) {
        ForEach(bank.allCards, id: \.self) { cardDigits in
          cardFace(cardDigits)
            .frame(width: cardWidth)
            .scrollTransition(axis: .horizontal) { content, phase in
              content
                .scaleEffect(phase.isIdentity ? 1 : Constants.inactiveCardScale)
                .opacity(phase.isIdentity ? 1 : Constants.inactiveCardOpacity)
            }
            .id(cardDigits)
        }
      }
      .scrollTargetLayout()
      .padding(.top, BankStyle.Spacing.headerTop)
      .padding(.bottom, Constants.carouselBottomPadding)
    }
    .scrollClipDisabled()
    .scrollIndicators(.hidden)
    .scrollTargetBehavior(.viewAligned)
    .scrollPosition(id: $selectedDigits, anchor: .center)
    .contentMargins(.horizontal, (carouselWidth - cardWidth) / 2, for: .scrollContent)
  }

  private func cardFace(_ cardDigits: String) -> some View {
    BankCardFaceView(
      digits: cardDigits,
      balance: bank.account(forCard: cardDigits)?.balanceText ?? "",
      settings: bank.settings(forCard: cardDigits)
    )
    .overlay(alignment: .trailing) {
      if cardDigits == digits {
        designButton
          .offset(x: Constants.designButtonSize / 2)
      }
    }
  }

  private var designButton: some View {
    Button {
      bank.showUnavailable()
    } label: {
      Image(systemName: "paintbrush.pointed.fill")
        .font(.title3)
        .foregroundStyle(BankStyle.Colors.accent)
        .frame(width: Constants.designButtonSize, height: Constants.designButtonSize)
        .background(BankStyle.Colors.surface, in: .circle)
        .shadow(color: BankStyle.Shadows.color, radius: BankStyle.Shadows.radius)
    }
    .buttonStyle(.plain)
    .accessibilityLabel("Дизайн карты")
  }

  // MARK: - Panels

  private var controls: some View {
    HStack(spacing: .zero) {
      controlButton(
        settings.isBlocked ? "Разблокировать" : "Блокировать",
        symbol: settings.isBlocked ? "lock.open.fill" : "lock.fill"
      ) {
        isConfirmingBlock = true
      }
      controlButton(settings.isFrozen ? "Разморозить" : "Заморозить", symbol: "snowflake") {
        withAnimation(reduceMotion ? nil : BankStyle.Motion.fade) {
          bank.updateSettings(forCard: digits) { $0.isFrozen.toggle() }
        }
      }
      .disabled(settings.isBlocked)
    }
    .frame(height: Constants.controlsHeight)
    .background(
      LinearGradient(
        colors: [BankStyle.Colors.reward, Color(white: 0.33)],
        startPoint: .top,
        endPoint: .bottom
      ),
      in: .rect(cornerRadius: BankStyle.CornerRadius.sheet)
    )
  }

  private func controlButton(
    _ title: LocalizedStringKey,
    symbol: String,
    action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      VStack(spacing: BankStyle.Spacing.small) {
        Image(systemName: symbol)
          .font(.title2)
        Text(title)
          .font(BankStyle.Typography.body.weight(.semibold))
      }
      .foregroundStyle(.white)
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .contentShape(.rect)
    }
    .buttonStyle(.plain)
  }

  private var operationsPanel: some View {
    let expenses = bank.monthlyExpenses(accountID: account?.id)
    return NavigationLink {
      BankHistoryView(accountID: account?.id)
    } label: {
      BankPanelView {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
          Text("Операции по карте")
            .font(BankStyle.Typography.heading)
          Text("Трат в \(bank.today.prepositionalMonthName()) \(expenses.reduce(0, +).rubles)")
            .font(.body)
          BankMeterView(values: expenses.map(Double.init), colors: BankStyle.Colors.chart)
            .padding(.top, BankStyle.Spacing.small)
        }
      }
    }
    .buttonStyle(.plain)
  }

  private var requisitesPanel: some View {
    let requisites = BankCardRequisites(digits: digits)
    return BankPanelView {
      HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
        Text("Реквизиты")
          .font(BankStyle.Typography.heading)
        Spacer(minLength: .zero)
        Button(isShowingRequisites ? "Скрыть" : "Показать") {
          isShowingRequisites.toggle()
        }
        .font(.body)
      }
      requisiteField(isShowingRequisites ? requisites.number : Constants.concealedNumber + digits)
      HStack(spacing: BankStyle.Spacing.medium) {
        requisiteField(isShowingRequisites ? requisites.expiry : Constants.concealedExpiry)
        requisiteField(isShowingRequisites ? requisites.cvc : Constants.concealedCVC)
      }
      if isShowingRequisites {
        Text("Реквизиты вымышленные, оплатить ими нельзя")
          .font(BankStyle.Typography.label)
          .foregroundStyle(.secondary)
      }
    }
  }

  private func requisiteField(_ text: String) -> some View {
    Text(text.bankTranslated)
      .font(.body.monospacedDigit())
      .foregroundStyle(isShowingRequisites ? .primary : .secondary)
      .textSelection(.enabled)
      .padding(.horizontal, BankStyle.Spacing.page)
      .frame(maxWidth: .infinity, minHeight: Constants.fieldHeight, alignment: .leading)
      .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
  }

  private var limitPanel: some View {
    BankPanelView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
        if let limit = settings.monthlyLimit {
          let spent = bank.monthlyExpenses(accountID: account?.id).reduce(0, +)
          Text("Лимит \(limit.rubles) в месяц")
            .font(BankStyle.Typography.heading)
          Text("Осталось \(max(0, limit - spent).rubles)")
            .font(.body)
        } else {
          Text("Лимит не установлен")
            .font(BankStyle.Typography.heading)
          Text("Можно тратить всю сумму со счёта")
            .font(.body)
        }
      }
      insetButton(settings.monthlyLimit == nil ? "Установить лимит" : "Изменить лимит") {
        isChoosingLimit = true
      }
    }
  }

  @ViewBuilder
  private var accountPanel: some View {
    if let account {
      BankPanelView {
        HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
          Text("Привязана к счёту")
            .font(BankStyle.Typography.heading)
          Spacer(minLength: .zero)
          Menu("Изменить") {
            ForEach(bank.accounts.filter { $0.id != account.id }) { target in
              Button(target.name.bankTranslated) {
                bank.moveCard(digits, toAccountID: target.id)
              }
            }
          }
          .font(.body)
        }
        BankAccountRowView(
          name: account.name,
          balance: account.balanceText,
          secondaryBalance: account.dollarText,
          icon: account.icon,
          cards: []
        )
      }
    }
  }

  private var reissueButton: some View {
    insetButton("Перевыпустить карту") { isConfirmingReissue = true }
  }

  // MARK: - Private Methods

  private func insetButton(_ title: LocalizedStringKey, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      Text(title)
        .font(.body)
        .foregroundStyle(BankStyle.Colors.accent)
        .frame(maxWidth: .infinity, minHeight: BankStyle.Size.button)
        .background(BankStyle.Colors.inset, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
    }
    .buttonStyle(.plain)
  }

  private func reissue() {
    guard let number = bank.reissueCard(digits) else { return }
    selectedDigits = number
    bank.alertMessage = String(localized: "Карта перевыпущена: •• \(number)")
  }
}

#Preview("Светлая") {
  BankCardDetailsView(digits: "1906")
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  BankCardDetailsView(digits: "1906")
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
