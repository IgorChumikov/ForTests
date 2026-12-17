import SwiftUI

extension View {
  /// Показывает алерт, пока `message` не равен `nil`, и сбрасывает его при закрытии.
  ///
  /// С заголовком `title` он идёт жирным, а `message` — обычным текстом под ним.
  /// Без заголовка жирным показывается сам `message`.
  func bankAlert(title: String? = nil, message: Binding<String?>) -> some View {
    alert(
      title ?? message.wrappedValue ?? "",
      isPresented: Binding(
        get: { message.wrappedValue != nil },
        set: { isPresented in
          if !isPresented { message.wrappedValue = nil }
        }
      )
    ) {
      Button("Закрыть", role: .cancel) {}
    } message: {
      if title != nil, let text = message.wrappedValue {
        Text(text.bankTranslated)
      }
    }
  }
}
