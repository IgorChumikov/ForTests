import SwiftUI

/// Карточка «Мой дом»: интерьер из символов и плашка о платежах.
struct BankMyHomeCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let height: CGFloat = 230
    static let sofaSize: CGFloat = 150
    static let plantSize: CGFloat = 70
    static let lampSize: CGFloat = 96
    static let sofaColor = Color(red: 0.86, green: 0.82, blue: 0.74)
    static let plantColor = Color(red: 0.3, green: 0.5, blue: 0.36)
    static let lampColor = Color(red: 0.95, green: 0.8, blue: 0.55)
    static let noticeFillOpacity = 0.55
  }

  // MARK: - Private Properties

  @State private var isDetailPresented = false

  // MARK: - Body

  var body: some View {
    Button {
      isDetailPresented = true
    } label: {
      VStack(spacing: BankStyle.Spacing.page) {
        Text("Мой дом")
          .font(BankStyle.Typography.heading)
          .foregroundStyle(.primary)
        Spacer(minLength: .zero)
        interior
      }
      .padding(BankStyle.Spacing.page)
      .frame(maxWidth: .infinity, minHeight: Constants.height)
      .background(BankStyle.Colors.surface, in: .rect(cornerRadius: BankStyle.CornerRadius.sheet))
      .contentShape(.rect(cornerRadius: BankStyle.CornerRadius.sheet))
    }
    .buttonStyle(.plain)
    .bankFavoriteSheet(
      title: String(localized: "Мой дом"),
      icon: "sofa.fill",
      color: .orange,
      isPresented: $isDetailPresented
    )
  }

  // MARK: - UI Components

  private var interior: some View {
    HStack(alignment: .bottom, spacing: BankStyle.Spacing.small) {
      symbol("camera.macro", size: Constants.plantSize, color: Constants.plantColor)
      symbol("sofa.fill", size: Constants.sofaSize, color: Constants.sofaColor)
        .overlay(alignment: .bottom) { notice }
      symbol("lamp.floor.fill", size: Constants.lampSize, color: Constants.lampColor)
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("Можно добавить платежи")
  }

  private var notice: some View {
    Label("Можно добавить платежи", systemImage: "exclamationmark.triangle.fill")
      .font(BankStyle.Typography.body.weight(.medium))
      .foregroundStyle(.white)
      .lineLimit(1)
      .fixedSize()
      .padding(.horizontal, BankStyle.Spacing.medium)
      .padding(.vertical, BankStyle.Spacing.small)
      .background(.black.opacity(Constants.noticeFillOpacity), in: .capsule)
  }

  // MARK: - Private Methods

  private func symbol(_ name: String, size: CGFloat, color: Color) -> some View {
    Image(systemName: name)
      .resizable()
      .scaledToFit()
      .foregroundStyle(color.gradient)
      .frame(width: size, height: size)
      .shadow(color: .black.opacity(0.12), radius: 6, y: 4)
  }
}

#Preview {
  BankMyHomeCardView()
    .padding()
    .background(BankStyle.Colors.canvas)
    .environment(BankViewModel())
}
