import SwiftUI

/// Вкладка «Платежи».
struct BankPayments: View {
  @Environment(BankViewModel.self) private var bank
  @State private var model = PaymentsViewModel()
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  var body: some View {
    BankScrollScreen {
      VStack(spacing: BankStyle.Spacing.page) {
        header
        BankSearchField(text: $model.query)
        if model.query.isEmpty {
          favorites
          HStack(spacing: BankStyle.Spacing.small + 2) {
            ForEach(model.quickLinks) { service in
              BankServiceLink(service: service) { BankChip(title: service.title, icon: service.icon) }
            }
          }
          BankPhoneTransfer(contacts: model.contacts)
          ForEach(model.sections) { section in
            BankServiceRow(section: section)
          }
        } else {
          searchResults
        }
      }
      .padding(.horizontal, BankStyle.Spacing.page)
      .padding(.bottom, BankStyle.Spacing.page)
    } bar: {
      BankNavigationBar(title: "Платежи") { scanButton(compact: true) }
    }
    .bankServiceDestinations()
  }

  private var header: some View {
    HStack {
      Text("Платежи").font(BankStyle.Typography.pageTitle).accessibilityAddTraits(.isHeader)
      Spacer()
      scanButton(compact: false)
    }.padding(.top, BankStyle.Spacing.headerTop)
  }

  @ViewBuilder private func scanButton(compact: Bool) -> some View {
    if compact {
      Button("Сканировать", systemImage: BankStyle.Icons.scan) { bank.sheet = .scan }
        .labelStyle(.iconOnly).font(.title3).foregroundStyle(BankStyle.Colors.accent)
    } else {
      Button("Сканировать", systemImage: BankStyle.Icons.scan) { bank.sheet = .scan }
        .font(BankStyle.Typography.label.weight(.semibold)).foregroundStyle(.white)
        .padding(.horizontal, BankStyle.Spacing.medium)
        .frame(minHeight: BankStyle.Size.compactButton)
        .background(BankStyle.Colors.accent, in: .capsule)
    }
  }

  private var favorites: some View {
    BankPanel {
      BankSectionHeader(title: "Избранное") {
        NavigationLink("Все") {
          BankServiceCatalog(title: "Избранное", services: model.favorites)
        }
      }
      BankCarousel(spacing: BankStyle.Spacing.small) {
        ForEach(model.favorites) { service in
          BankServiceLink(service: service) {
            BankShortcut(
              title: service.title, icon: service.icon, tint: service.tint,
              fill: model.isSuggested(service) ? BankStyle.Colors.infoPale : BankStyle.Colors.canvas,
              removeAction: model.isSuggested(service)
                ? {
                  withAnimation(reduceMotion ? nil : BankStyle.Motion.expand) {
                    model.removeFavorite(service)
                  }
                } : nil)
          }
          .transition(.scale.combined(with: .opacity))
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
    }
  }

  private var searchResults: some View {
    BankPanel {
      if model.searchResults.isEmpty {
        ContentUnavailableView.search(text: model.query)
      } else {
        ForEach(model.searchResults) { service in
          BankServiceLink(service: service) {
            Label {
              Text(service.title).font(BankStyle.Typography.body)
                .frame(maxWidth: .infinity, alignment: .leading)
            } icon: {
              Image(systemName: service.icon).foregroundStyle(service.tint)
            }
            .contentShape(.rect)
          }
        }
      }
    }
  }
}

/// Панель секции сервисов с горизонтальной прокруткой плиток.
struct BankServiceRow: View {
  let section: BankServiceSection
  var body: some View {
    BankPanel {
      BankSectionHeader(title: section.title) {
        if section.showsAll {
          NavigationLink("Все") {
            BankServiceCatalog(title: section.title, services: section.services)
          }
        }
      }
      BankCarousel(spacing: BankStyle.Spacing.small) {
        ForEach(section.services) { service in
          BankServiceLink(service: service) {
            BankShortcut(title: service.title, icon: service.icon, tint: service.tint)
          }
        }
      }
      .padding(.horizontal, -BankStyle.Spacing.inset)
      .contentMargins(.horizontal, BankStyle.Spacing.inset, for: .scrollContent)
    }
  }
}

#Preview("Светлая") { NavigationStack { BankPayments() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankPayments() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
