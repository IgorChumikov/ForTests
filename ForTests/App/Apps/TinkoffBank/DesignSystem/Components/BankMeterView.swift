import SwiftUI

/// Полоса долей трат: каждая категория занимает часть ширины пропорционально сумме.
struct BankMeterView: View {
  // MARK: - Constants

  private enum Constants {
    static let height: CGFloat = 9
  }

  // MARK: - Public Properties

  let values: [Double]
  var colors: [Color] = [.teal, .orange, .pink, .purple]

  // MARK: - Private Properties

  private var total: Double {
    max(1, values.reduce(0) { $0 + max(0, $1) })
  }

  // MARK: - Body

  var body: some View {
    GeometryReader { proxy in
      HStack(spacing: .zero) {
        ForEach(values.indices, id: \.self) { index in
          Rectangle()
            .fill(color(at: index))
            .frame(width: proxy.size.width * max(0, values[index]) / total)
        }
      }
    }
    .frame(height: Constants.height)
    .background(BankStyle.Colors.inset)
    .clipShape(.capsule)
    .accessibilityHidden(true)
  }

  // MARK: - Private Methods

  private func color(at index: Int) -> Color {
    index < colors.count ? colors[index] : .secondary
  }
}

#Preview {
  VStack(spacing: BankStyle.Spacing.page) {
    BankMeterView(values: [60, 20, 10, 10])
    BankMeterView(values: [])
  }
  .padding()
}
