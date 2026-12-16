import SwiftUI

extension View {
  /// Показывает демо-алерт, пока `message` не равно `nil`, и сбрасывает его при закрытии.
  func bankAlert(message: Binding<String?>) -> some View {
    alert(
      "Демо",
      isPresented: Binding(
        get: { message.wrappedValue != nil },
        set: { isPresented in
          if !isPresented { message.wrappedValue = nil }
        }
      )
    ) {
      Button("Закрыть", role: .cancel) {}
    } message: {
      Text(message.wrappedValue ?? "")
    }
  }
}
