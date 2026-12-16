import SwiftUI

/// Демонстрационный экран сервиса, куда ведут плитки всех вкладок.
struct BankServiceScreen: View {
  @Environment(BankViewModel.self) private var bank
  let service: BankService
  var body: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        Image(systemName: service.icon).font(.largeTitle).symbolRenderingMode(.hierarchical)
          .foregroundStyle(service.tint)
          .frame(width: BankStyle.Size.store, height: BankStyle.Size.store)
          .background(service.tint.opacity(0.14), in: .circle)
          .padding(.top, BankStyle.Spacing.page)
          .accessibilityHidden(true)
        Text(service.title).font(BankStyle.Typography.pageTitle).multilineTextAlignment(.center)
        if let subtitle = service.subtitle {
          Text(subtitle).font(BankStyle.Typography.body).foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
        }
        BankPanel {
          ForEach(steps, id: \.self) { step in
            Label {
              Text(step)
            } icon: {
              Image(systemName: "checkmark.circle.fill").symbolRenderingMode(.palette)
                .foregroundStyle(.white, BankStyle.Colors.positive)
            }
            .font(BankStyle.Typography.body)
          }
        }
        Button("Продолжить") { bank.notice = "Демо: сервис «\(service.title)» не подключён" }
          .buttonStyle(.bankPrimary)
      }.padding(BankStyle.Spacing.page)
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(service.title)
    .navigationBarTitleDisplayMode(.inline)
  }
  private let steps = ["Тестовые данные", "Без реальных платежей", "Можно вернуться назад"]
}

/// Открывает сервис: системный лист, если он задан, иначе экран сервиса в навигационном стеке.
struct BankServiceLink<Label: View>: View {
  @Environment(BankViewModel.self) private var bank
  let service: BankService
  @ViewBuilder var label: () -> Label
  var body: some View {
    Group {
      if let sheet = service.sheet {
        Button { bank.sheet = sheet } label: { label() }
      } else {
        NavigationLink(value: service) { label() }
      }
    }
    .buttonStyle(.plain)
  }
}

extension View {
  /// Регистрирует переходы к `BankService` в навигационном стеке вкладки.
  func bankServiceDestinations() -> some View {
    navigationDestination(for: BankService.self) { BankServiceScreen(service: $0) }
  }
}

#Preview {
  NavigationStack {
    BankServiceScreen(
      service: BankService(title: "ЖКХ", icon: "house.fill", subtitle: "Оплата по реквизитам"))
  }.environment(BankViewModel())
}
