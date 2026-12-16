import SwiftUI

/// Прокручиваемый экран с собственной шапкой: крупный заголовок уезжает вместе с контентом,
/// а после порога сверху плавно появляется компактная панель `bar`.

struct BankScrollScreen<Content: View, Bar: View>: View {
  var threshold = BankStyle.Size.collapse
  var background = BankStyle.Colors.canvas
  /// Заливка области статус-бара, пока панель свёрнута: продолжает цвет героя-баннера.
  var statusBarFill: Color?
  @ViewBuilder var content: () -> Content
  @ViewBuilder var bar: () -> Bar
  @State private var isCollapsed = false
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  var body: some View {
    ScrollView {
      content()
    }
    .scrollDismissesKeyboard(.interactively)
    .onScrollGeometryChange(for: Bool.self) { geometry in
      geometry.contentOffset.y + geometry.contentInsets.top > threshold
    } action: { _, collapsed in
      withAnimation(reduceMotion ? nil : BankStyle.Motion.fade) { isCollapsed = collapsed }
    }
    .overlay(alignment: .top) {
      if let statusBarFill, !isCollapsed {
        Color.clear.frame(height: 0).background(statusBarFill, ignoresSafeAreaEdges: .top)
      }
    }
    .overlay(alignment: .top) {
      if isCollapsed {
        bar()
          .padding(.horizontal, BankStyle.Spacing.page)
          .frame(maxWidth: .infinity, minHeight: BankStyle.Size.navigationBar)
          .padding(.bottom, BankStyle.Spacing.small)
          .background { Rectangle().fill(.bar).ignoresSafeArea(edges: .top) }
          .transition(.opacity)
      }
    }
    .background(background.ignoresSafeArea())
    .toolbar(.hidden, for: .navigationBar)
  }
}

/// Компактная панель с заголовком по центру и действием справа.
struct BankNavigationBar<Trailing: View>: View {
  let title: String
  @ViewBuilder var trailing: () -> Trailing
  var body: some View {
    ZStack {
      Text(title).font(BankStyle.Typography.cardTitle).accessibilityAddTraits(.isHeader)
      HStack {
        Spacer()
        trailing()
      }
    }
  }
}

#Preview {
  NavigationStack {
    BankScrollScreen {
      VStack(alignment: .leading) {
        Text("Платежи").font(BankStyle.Typography.pageTitle)
        ForEach(0..<30) { Text("Строка \($0)") }
      }.padding()
    } bar: {
      BankNavigationBar(title: "Платежи") { Image(systemName: "qrcode.viewfinder") }
    }
  }
}
