import SwiftUI

extension View {
  /// Показывает алерт с текстом `message`, пока он не равен `nil`, и сбрасывает его при закрытии.
  func bankAlert(message: Binding<String?>) -> some View {
    alert(
      message.wrappedValue ?? "",
      isPresented: Binding(
        get: { message.wrappedValue != nil },
        set: { isPresented in
          if !isPresented { message.wrappedValue = nil }
        }
      )
    ) {
      Button("Закрыть", role: .cancel) {}
    }
  }
}
