import SwiftUI

/// Открывает сервис: системный лист, если он задан, иначе экран сервиса в навигационном стеке.
///
/// Экран, внутри которого используется ссылка, регистрирует переход через
/// ``SwiftUICore/View/bankServiceDestinations()``.
struct BankServiceLinkView<Label: View>: View {
  // MARK: - Public Properties

  let service: BankService
  @ViewBuilder var label: () -> Label

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  var body: some View {
    Group {
      if let sheet = service.sheet {
        Button {
          bank.presentedSheet = sheet
        } label: {
          label()
        }
      } else {
        NavigationLink(value: service) {
          label()
        }
      }
    }
    .buttonStyle(.plain)
  }
}

extension View {
  /// Регистрирует переходы к ``BankService`` в навигационном стеке вкладки.
  func bankServiceDestinations() -> some View {
    navigationDestination(for: BankService.self) { service in
      BankServiceView(service: service)
    }
  }
}

#Preview {
  NavigationStack {
    BankServiceLinkView(service: BankService(title: "ЖКХ", icon: "house.fill")) {
      BankShortcutView(title: "ЖКХ", icon: "house.fill")
    }
    .bankServiceDestinations()
  }
  .environment(BankViewModel())
}
