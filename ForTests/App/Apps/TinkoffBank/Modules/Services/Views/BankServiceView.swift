import SwiftUI

/// Демонстрационный экран сервиса, куда ведут плитки всех вкладок.
struct BankServiceView: View {
  // MARK: - Constants

  private enum Constants {
    static let iconFillOpacity = 0.14
    static let steps = ["Данные под защитой", "Без комиссии", "Можно вернуться назад"]
  }

  // MARK: - Public Properties

  let service: BankService

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank

  // MARK: - Body

  var body: some View {
    ScrollView {
      VStack(spacing: BankStyle.Spacing.page) {
        icon
        Text(service.title.bankTranslated)
          .font(BankStyle.Typography.pageTitle)
          .multilineTextAlignment(.center)
        if let subtitle = service.subtitle {
          Text(subtitle.bankTranslated)
            .font(BankStyle.Typography.body)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
        }
        steps
        Button("Продолжить") {
          bank.showUnavailable()
        }
        .buttonStyle(.bankPrimary)
      }
      .padding(BankStyle.Spacing.page)
    }
    .background(BankStyle.Colors.canvas)
    .navigationTitle(service.title)
    .navigationBarTitleDisplayMode(.inline)
    .toolbarRole(.editor)
  }

  // MARK: - UI Components

  private var icon: some View {
    Image(systemName: service.icon)
      .font(.largeTitle)
      .symbolRenderingMode(.hierarchical)
      .foregroundStyle(service.tint)
      .frame(width: BankStyle.Size.store, height: BankStyle.Size.store)
      .background(service.tint.opacity(Constants.iconFillOpacity), in: .circle)
      .padding(.top, BankStyle.Spacing.page)
      .accessibilityHidden(true)
  }

  private var steps: some View {
    BankPanelView {
      ForEach(Constants.steps, id: \.self) { step in
        Label {
          Text(step.bankTranslated)
        } icon: {
          Image(systemName: "checkmark.circle.fill")
            .symbolRenderingMode(.palette)
            .foregroundStyle(.white, BankStyle.Colors.positive)
        }
        .font(BankStyle.Typography.body)
      }
    }
  }
}

#Preview {
  NavigationStack {
    BankServiceView(
      service: BankService(title: "ЖКХ", icon: "house.fill", subtitle: "Оплата по реквизитам")
    )
  }
  .environment(BankViewModel())
}
