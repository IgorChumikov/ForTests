import SwiftUI

/// Полный список сервисов с поиском: открывается по кнопке «Все».
struct BankServiceCatalogView: View {
  // MARK: - Public Properties

  let title: String
  let services: [BankService]

  // MARK: - Private Properties

  @State private var query = ""

  private var filteredServices: [BankService] {
    query.isEmpty ? services : services.filter { $0.title.localizedCaseInsensitiveContains(query) }
  }

  private var columns: [GridItem] {
    [GridItem(.adaptive(minimum: BankStyle.Size.shortcutWidth), alignment: .top)]
  }

  // MARK: - Body

  var body: some View {
    ScrollView {
      LazyVGrid(columns: columns, spacing: BankStyle.Spacing.medium) {
        ForEach(filteredServices) { service in
          BankServiceLinkView(service: service) {
            BankShortcutView(
              title: service.title,
              icon: service.icon,
              tint: service.tint,
              fill: BankStyle.Colors.surface
            )
          }
        }
      }
      .padding(BankStyle.Spacing.page)
      .overlay {
        if filteredServices.isEmpty {
          ContentUnavailableView.search(text: query)
        }
      }
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(title)
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
    .toolbar(.visible, for: .navigationBar)
    .searchable(text: $query, prompt: "Поиск")
  }
}

#Preview {
  NavigationStack {
    BankServiceCatalogView(
      title: "Платежи",
      services: PaymentsViewModel.sampleSections[1].services
    )
  }
  .environment(BankViewModel())
}
