import SwiftUI

/// Миниатюра банковской карты с последними цифрами номера.
struct BankCardView: View {
  // MARK: - Constants

  private enum Constants {
    static let aspectRatio: CGFloat = 1.58
    static let decorationOpacity = 0.35
    static let landscapeOpacity = 0.4
  }

  /// Оформление карты демо-набора. Карты без особого дизайна получают пейзаж.
  private enum Design {
    case leaf, hexagons, chevrons, globe, landscape

    init(digits: String) {
      switch digits {
      case "1906": self = .leaf
      case "1184": self = .hexagons
      case "2715": self = .chevrons
      case "9342": self = .globe
      default: self = .landscape
      }
    }

    var colorIndex: Int {
      switch self {
      case .leaf: 0
      case .hexagons: 1
      case .chevrons: 2
      case .globe: 3
      case .landscape: 4
      }
    }

    var symbol: String {
      switch self {
      case .leaf: "leaf.fill"
      case .hexagons: "circle.hexagongrid.fill"
      case .chevrons: "chevron.right.2"
      case .globe: "globe"
      case .landscape: "mountain.2.fill"
      }
    }
  }

  // MARK: - Public Properties

  let digits: String
  var color: Color?

  // MARK: - Private Properties

  private var design: Design { Design(digits: digits) }

  // MARK: - Body

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: BankStyle.CornerRadius.card)
    shape
      .fill(color ?? BankStyle.Colors.card[design.colorIndex])
      .aspectRatio(Constants.aspectRatio, contentMode: .fit)
      .overlay { decoration }
      .clipShape(shape)
      .overlay(alignment: .bottomLeading) {
        Text(digits)
          .font(BankStyle.Typography.micro)
          .foregroundStyle(.white)
          .padding(BankStyle.Spacing.tiny)
      }
      .accessibilityElement(children: .ignore)
      .accessibilityLabel("Карта \(digits)")
  }

  // MARK: - UI Components

  @ViewBuilder
  private var decoration: some View {
    if design == .landscape {
      Image(systemName: design.symbol)
        .resizable()
        .scaledToFill()
        .foregroundStyle(.white.opacity(Constants.landscapeOpacity))
    } else {
      Image(systemName: design.symbol)
        .resizable()
        .scaledToFit()
        .foregroundStyle(design == .leaf ? Color.pink : .white.opacity(Constants.decorationOpacity))
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
  }
}

#Preview {
  HStack(spacing: BankStyle.Spacing.medium) {
    BankCardView(digits: "1906")
    BankCardView(digits: "1184", color: .pink)
  }
  .padding()
}
