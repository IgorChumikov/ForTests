import SwiftUI

/// Вкладка «Платежи».
struct BankPaymentsView: View {
  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var model = PaymentsViewModel()

  // MARK: - Body

  var body: some View {
    BankCollapsingScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        header
        BankSearchFieldView(text: $model.query)
        if model.query.isEmpty {
          favorites
          quickLinks
          BankPhoneTransferView(contacts: model.contacts)
          ForEach(model.sections) { section in
            BankServiceRowView(section: section)
          }
        } else {
          searchResults
        }
      }
      .padding(.horizontal, BankStyle.Spacing.page)
      .padding(.bottom, BankStyle.Spacing.page)
    } bar: {
      BankNavigationBarView(title: "Платежи") {
        compactScanButton
      }
    }
    .bankServiceDestinations()
  }

  // MARK: - UI Components

  private var header: some View {
    HStack(spacing: BankStyle.Spacing.small) {
      Text("Платежи")
        .font(BankStyle.Typography.pageTitle)
        .accessibilityAddTraits(.isHeader)
      Spacer(minLength: BankStyle.Spacing.small)
      scanButton
    }
    .padding(.top, BankStyle.Spacing.headerTop)
  }

  private var scanButton: some View {
    Button("Сканировать", systemImage: BankStyle.Icons.scan) { bank.presentedSheet = .scan }
      .font(BankStyle.Typography.label.weight(.semibold))
      .foregroundStyle(.white)
      .padding(.horizontal, BankStyle.Spacing.medium)
      .frame(minHeight: BankStyle.Size.compactButton)
      .background(BankStyle.Colors.accent, in: .capsule)
  }

  private var compactScanButton: some View {
    Button("Сканировать", systemImage: BankStyle.Icons.scan) { bank.presentedSheet = .scan }
      .labelStyle(.iconOnly)
      .font(.title3)
      .foregroundStyle(BankStyle.Colors.accent)
  }

  private var favorites: some View {
    BankPanelView {
      BankSectionHeaderView(title: "Избранное") {
        NavigationLink("Все") {
          BankServiceCatalogView(title: "Избранное", services: model.favorites)
        }
      }
      BankCarouselView(spacing: BankStyle.Spacing.small) {
        ForEach(model.favorites) { service in
          BankServiceLinkView(service: service) {
            favoriteShortcut(for: service)
          }
          .transition(.scale.combined(with: .opacity))
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }

  private var quickLinks: some View {
    HStack(spacing: BankStyle.Spacing.regular) {
      ForEach(model.quickLinks) { service in
        BankServiceLinkView(service: service) {
          BankChipView(title: service.title, icon: service.icon)
        }
      }
    }
  }

  private var searchResults: some View {
    BankPanelView {
      if model.searchResults.isEmpty {
        ContentUnavailableView.search(text: model.query)
      } else {
        ForEach(model.searchResults) { service in
          BankServiceLinkView(service: service) {
            Label {
              Text(service.title.bankTranslated)
                .font(BankStyle.Typography.body)
                .frame(maxWidth: .infinity, alignment: .leading)
            } icon: {
              Image(systemName: service.icon)
                .foregroundStyle(service.tint)
            }
            .contentShape(.rect)
          }
        }
      }
    }
  }

  // MARK: - Private Methods

  private func favoriteShortcut(for service: BankService) -> some View {
    let isSuggested = model.isSuggested(service)
    return BankShortcutView(
      title: service.title,
      icon: service.icon,
      tint: service.tint,
      fill: isSuggested ? BankStyle.Colors.infoPale : BankStyle.Colors.canvas,
      removeAction: isSuggested ? { removeFavorite(service) } : nil
    )
  }

  private func removeFavorite(_ service: BankService) {
    withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
      model.removeFavorite(service)
    }
  }
}

#Preview("Светлая") {
  NavigationStack { BankPaymentsView() }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  NavigationStack { BankPaymentsView() }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
