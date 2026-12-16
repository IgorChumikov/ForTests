import SwiftUI

/// Полный список сервисов с поиском: открывается по кнопке «Все».
struct BankServiceCatalog: View {
  let title: String
  let services: [BankService]
  @State private var query = ""
  var body: some View {
    ScrollView {
      LazyVGrid(
        columns: [GridItem(.adaptive(minimum: BankStyle.Size.shortcutWidth), alignment: .top)],
        spacing: BankStyle.Spacing.medium
      ) {
        ForEach(filtered) { service in
          BankServiceLink(service: service) {
            BankShortcut(
              title: service.title, icon: service.icon, tint: service.tint,
              fill: BankStyle.Colors.surface)
          }
        }
      }
      .padding(BankStyle.Spacing.page)
      .overlay {
        if filtered.isEmpty { ContentUnavailableView.search(text: query) }
      }
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(title)
    .navigationBarTitleDisplayMode(.inline)
    .toolbar(.visible, for: .navigationBar)
    .searchable(text: $query, prompt: "Поиск")
  }
  private var filtered: [BankService] {
    query.isEmpty ? services : services.filter { $0.title.localizedCaseInsensitiveContains(query) }
  }
}

#Preview {
  NavigationStack {
    BankServiceCatalog(
      title: "Платежи",
      services: [
        BankService(title: "Мобильная связь", icon: "iphone"),
        BankService(title: "ЖКХ", icon: "house.fill"),
      ])
  }.environment(BankViewModel())
}
