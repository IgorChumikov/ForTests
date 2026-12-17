import SwiftUI

/// Профиль пользователя: аватар, безопасность, справки, документы, сервисы, помощь и выход.
struct BankUserProfileView: View {
  // MARK: - Constants

  private enum Constants {
    static let avatarSize: CGFloat = 110
    static let collapseThreshold: CGFloat = 150
    static let passportTint = Color(red: 0.78, green: 0.13, blue: 0.33)
    static let foreignPassportTint = Color(red: 0.96, green: 0.33, blue: 0.33)
  }

  // MARK: - Public Properties

  let name: String

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var isTitleVisible = false
  @State private var isShowingSettings = false
  @State private var isConfirmingLogout = false

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        header
        shortcuts
        documentsPanel
        Button {
          demo(String(localized: "Демо: подборка вакансий недоступна"))
        } label: {
          BankProfileLinkView(
            title: String(localized: "Моя карьера"),
            subtitle: String(localized: "Подборка вакансий и курсов для вашего развития"),
            icon: "briefcase.fill"
          )
        }
        .buttonStyle(.plain)
        NavigationLink {
          BankHistoryView()
        } label: {
          BankProfileLinkView(
            title: String(localized: "Заказы"),
            subtitle: String(localized: "Все ваши покупки у партнёров и билеты"),
            icon: "ticket.fill"
          )
        }
        .buttonStyle(.plain)
        Button {
          demo(String(localized: "Демо: отзывы недоступны"))
        } label: {
          BankProfileLinkView(
            title: String(localized: "Отзывы"),
            subtitle: String(localized: "Оставьте отзыв о покупках и компаниях"),
            icon: "star.bubble.fill"
          )
        }
        .buttonStyle(.plain)
        helpPanel
        logoutButton
      }
      .padding(BankStyle.Spacing.page)
    }
    .onScrollGeometryChange(for: Bool.self) { geometry in
      geometry.contentOffset.y + geometry.contentInsets.top > Constants.collapseThreshold
    } action: { _, isPastThreshold in
      isTitleVisible = isPastThreshold
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(isTitleVisible ? name : "")
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
    .toolbar {
      ToolbarItem(placement: .topBarTrailing) {
        Button("Настройки", systemImage: "gearshape.fill") { isShowingSettings = true }
      }
    }
    .sheet(isPresented: $isShowingSettings) {
      BankSettingsView()
    }
    .confirmationDialog("Выйти из приложения?", isPresented: $isConfirmingLogout, titleVisibility: .visible) {
      Button("Выйти", role: .destructive) {
        demo(String(localized: "Демо: выход недоступен, данные хранятся только на устройстве"))
      }
    }
  }

  // MARK: - UI Components

  private var header: some View {
    VStack(spacing: BankStyle.Spacing.medium) {
      BankAvatarView(size: Constants.avatarSize)
      Text(name)
        .font(.title.bold())
        .accessibilityAddTraits(.isHeader)
    }
    .padding(.vertical, BankStyle.Spacing.small)
  }

  private var shortcuts: some View {
    HStack(spacing: BankStyle.Spacing.page) {
      Button {
        isShowingSettings = true
      } label: {
        BankProfileTileView(
          title: String(localized: "Безопасность"),
          subtitle: String(localized: "Все способы защиты денег"),
          icon: "shield.lefthalf.filled"
        )
      }
      Button {
        demo(String(localized: "Демо: справки по счетам формируются в отделении"))
      } label: {
        BankProfileTileView(
          title: String(localized: "Справки"),
          subtitle: String(localized: "Заказать новые и скачать готовые"),
          icon: "doc.text.fill"
        )
      }
    }
    .buttonStyle(.plain)
  }

  private var documentsPanel: some View {
    BankPanelView {
      BankSectionHeaderView(title: String(localized: "Документы")) {
        NavigationLink("Все") { allDocuments }
          .font(.body)
      }
      BankCarouselView(spacing: BankStyle.Spacing.medium) {
        ForEach(BankDocument.samples) { document in
          documentTile(document)
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
      insetButton("Добавить документ") {
        demo(String(localized: "Демо: добавление документов недоступно"))
      }
    }
  }

  private var allDocuments: some View {
    ScrollView {
      LazyVGrid(
        columns: [GridItem(.adaptive(minimum: 150), spacing: BankStyle.Spacing.medium)],
        spacing: BankStyle.Spacing.medium
      ) {
        ForEach(BankDocument.samples) { documentTile($0) }
      }
      .padding(BankStyle.Spacing.page)
    }
    .background(BankStyle.Colors.page)
    .navigationTitle("Документы")
  }

  private var helpPanel: some View {
    BankPanelView {
      BankSectionHeaderView(title: String(localized: "Помощь")) {
        Button("Все темы") {
          demo(String(localized: "Задайте вопрос во вкладке «Чат» — ассистент подскажет"))
        }
        .font(.body)
      }
      BankCarouselView(spacing: BankStyle.Spacing.medium) {
        ForEach(BankHelpTopic.samples) { topic in
          Button {
            open(topic)
          } label: {
            BankProfileTileView(title: topic.title, subtitle: topic.subtitle, icon: topic.icon, style: .inset)
          }
          .buttonStyle(.plain)
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }

  private var logoutButton: some View {
    insetButton("Выйти из приложения", fill: BankStyle.Colors.surface) {
      isConfirmingLogout = true
    }
  }

  // MARK: - Private Methods

  private func documentTile(_ document: BankDocument) -> some View {
    BankProfileTileView(
      title: document.title,
      subtitle: document.owner,
      icon: "person.text.rectangle.fill",
      tint: document.kind == .passport ? Constants.passportTint : Constants.foreignPassportTint,
      style: .inset
    )
  }

  private func insetButton(
    _ title: LocalizedStringKey,
    fill: Color = BankStyle.Colors.inset,
    action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      Text(title)
        .font(.body)
        .foregroundStyle(BankStyle.Colors.accent)
        .frame(maxWidth: .infinity, minHeight: BankStyle.Size.button)
        .background(fill, in: .rect(cornerRadius: BankStyle.CornerRadius.large))
    }
    .buttonStyle(.plain)
  }

  private func open(_ topic: BankHelpTopic) {
    if topic.opensCard, let digits = bank.allCards.first {
      bank.presentedSheet = .card(digits: digits)
    } else {
      demo(String(localized: "Справка «\(topic.title)» — демо"))
    }
  }

  private func demo(_ message: String) {
    bank.alertMessage = message
  }
}

#Preview("Светлая") {
  NavigationStack { BankUserProfileView(name: "Игорь") }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankUserProfileView(name: "Игорь") }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
