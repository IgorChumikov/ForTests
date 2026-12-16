import SwiftUI

/// Панель секции сервисов с горизонтальной лентой плиток и кнопкой «Все».
struct BankServiceRowView: View {
  // MARK: - Public Properties

  let section: BankServiceSection

  // MARK: - Body

  var body: some View {
    BankPanelView {
      BankSectionHeaderView(title: section.title) {
        if section.showsAllButton {
          NavigationLink("Все") {
            BankServiceCatalogView(title: section.title, services: section.services)
          }
        }
      }
      BankCarouselView(spacing: BankStyle.Spacing.small) {
        ForEach(section.services) { service in
          BankServiceLinkView(service: service) {
            BankShortcutView(title: service.title, icon: service.icon, tint: service.tint)
          }
        }
      }
      .bankBleed(BankStyle.Spacing.inset)
    }
  }
}

#Preview {
  NavigationStack {
    BankServiceRowView(section: PaymentsViewModel.sampleSections[0])
      .padding()
  }
  .environment(BankViewModel())
}
