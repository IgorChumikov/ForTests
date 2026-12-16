import SwiftUI

/// Прокручиваемый экран с собственной шапкой: крупный заголовок уезжает вместе с контентом,
/// а после порога сверху плавно появляется компактная панель `bar`.
struct BankCollapsingScrollView<Content: View, Bar: View>: View {
  // MARK: - Public Properties

  var threshold = BankStyle.Size.collapse
  var background = BankStyle.Colors.canvas
  /// Заливка области статус-бара, пока панель скрыта: продолжает цвет баннера-героя.
  var statusBarFill: Color?
  @ViewBuilder var content: () -> Content
  @ViewBuilder var bar: () -> Bar

  // MARK: - Private Properties

  @State private var isCollapsed = false
  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  // MARK: - Body

  var body: some View {
    ScrollView {
      content()
    }
    .scrollDismissesKeyboard(.interactively)
    .onScrollGeometryChange(for: Bool.self) { geometry in
      geometry.contentOffset.y + geometry.contentInsets.top > threshold
    } action: { _, isPastThreshold in
      withAnimation(reduceMotion ? nil : BankStyle.Motion.fade) {
        isCollapsed = isPastThreshold
      }
    }
    .overlay(alignment: .top) { statusBarBackground }
    .overlay(alignment: .top) { compactBar }
    .background(background.ignoresSafeArea())
    .toolbar(.hidden, for: .navigationBar)
  }

  // MARK: - UI Components

  @ViewBuilder
  private var statusBarBackground: some View {
    if let statusBarFill, !isCollapsed {
      Color.clear
        .frame(height: .zero)
        .background(statusBarFill, ignoresSafeAreaEdges: .top)
    }
  }

  @ViewBuilder
  private var compactBar: some View {
    if isCollapsed {
      bar()
        .padding(.horizontal, BankStyle.Spacing.page)
        .frame(maxWidth: .infinity, minHeight: BankStyle.Size.navigationBar)
        .padding(.bottom, BankStyle.Spacing.small)
        .background {
          Rectangle()
            .fill(.bar)
            .ignoresSafeArea(edges: .top)
        }
        .transition(.opacity)
    }
  }
}

#Preview {
  NavigationStack {
    BankCollapsingScrollView {
      VStack(alignment: .leading, spacing: BankStyle.Spacing.small) {
        Text("Платежи").font(BankStyle.Typography.pageTitle)
        ForEach(0..<30) { Text("Строка \($0)") }
      }
      .padding()
    } bar: {
      BankNavigationBarView(title: "Платежи") {
        Image(systemName: BankStyle.Icons.scan)
      }
    }
  }
}
