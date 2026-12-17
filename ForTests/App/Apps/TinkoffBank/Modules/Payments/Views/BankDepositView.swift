import SwiftUI

/// Лист «Откуда пополнить»: свои счета, другой банк, QR-код и сбор денег.
struct BankDepositView: View {
  // MARK: - Constants

  private enum Constants {
    static let qrSymbol = "qrcode.viewfinder"
    static let collectionSymbol = "person.crop.circle.badge.plus"
    static let collectionAmount = 1000
  }

  // MARK: - Private Properties

  @Environment(BankViewModel.self) private var bank
  @State private var path: [BankDepositSource] = []
  @State private var isSourceListExpanded = false

  // MARK: - Body

  var body: some View {
    NavigationStack(path: $path) {
      ScrollView {
        VStack(alignment: .leading, spacing: BankStyle.Spacing.page) {
          header
          sources
          actions
        }
        .padding(BankStyle.Spacing.page)
      }
      .toolbarVisibility(.hidden, for: .navigationBar)
      .navigationDestination(for: BankDepositSource.self) { source in
        BankDepositAmountView(source: source)
      }
    }
    .toolbarRole(.editor)
  }

  // MARK: - UI Components

  private var header: some View {
    HStack(alignment: .firstTextBaseline, spacing: BankStyle.Spacing.small) {
      Text("Откуда пополнить")
        .font(.title2.bold())
        .accessibilityAddTraits(.isHeader)
      Spacer(minLength: .zero)
      Button("Выбрать банк") { path.append(.otherBank) }
        .font(.body)
    }
    .padding(.top, BankStyle.Spacing.medium)
  }

  private var sources: some View {
    let accounts = bank.depositSources(isExpanded: isSourceListExpanded)
    return VStack(spacing: BankStyle.Spacing.small) {
      ForEach(accounts.prefix(1)) { accountButton($0) }
      if bank.hasHiddenDepositSources {
        toggleButton
      }
      ForEach(accounts.dropFirst()) { accountButton($0) }
    }
  }

  private var toggleButton: some View {
    Button {
      withAnimation(BankStyle.Motion.expand) { isSourceListExpanded.toggle() }
    } label: {
      Label(
        isSourceListExpanded ? "Скрыть" : "Скрытые счета",
        systemImage: isSourceListExpanded ? "eye.slash.fill" : "eye.fill"
      )
      .font(BankStyle.Typography.body.weight(.medium))
      .foregroundStyle(.primary)
      .padding(.horizontal, BankStyle.Spacing.page)
      .frame(minHeight: BankStyle.Size.compactButton)
      .background(BankStyle.Colors.canvas, in: .capsule)
    }
    .buttonStyle(.plain)
    .frame(maxWidth: .infinity)
  }

  private var actions: some View {
    HStack(spacing: BankStyle.Spacing.page) {
      Button {
        bank.presentedSheet = .scan
      } label: {
        BankDepositActionCardView(title: String(localized: "По QR-коду"), symbol: Constants.qrSymbol)
      }
      ShareLink(item: String(localized: "Сбор · \(Constants.collectionAmount.rubles)")) {
        BankDepositActionCardView(
          title: String(localized: "Создать сбор денег"),
          symbol: Constants.collectionSymbol
        )
      }
    }
    .buttonStyle(.plain)
    .padding(.top, BankStyle.Spacing.small)
  }

  // MARK: - Private Methods

  private func accountButton(_ account: BankAccount) -> some View {
    Button {
      path.append(.account(id: account.id))
    } label: {
      BankDepositAccountRowView(account: account)
    }
    .buttonStyle(.plain)
  }
}

#Preview("Светлая") {
  Color.clear
    .sheet(isPresented: .constant(true)) {
      BankDepositView()
        .presentationDetents([.medium, .large])
    }
    .environment(BankViewModel())
}

#Preview("Тёмная") {
  Color.clear
    .sheet(isPresented: .constant(true)) {
      BankDepositView()
        .presentationDetents([.medium, .large])
    }
    .environment(BankViewModel())
    .preferredColorScheme(.dark)
}
