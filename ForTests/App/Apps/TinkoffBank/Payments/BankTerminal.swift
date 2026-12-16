import SwiftUI

struct BankTerminal: View {
  @Environment(BankViewModel.self) private var model
  var scan = false
  @Environment(\.dismiss) private var dismiss
  @State private var hidden = true
  @State private var light = false
  @State private var result = false
  var body: some View {
    @Bindable var model = model
    VStack(spacing: 24) {
      HStack {
        Button("Закрыть", systemImage: "xmark.circle.fill") { dismiss() }.labelStyle(.iconOnly)
        Spacer()
        Text("Демо").font(.caption)
      }
      Spacer()
      Image(systemName: scan ? "qrcode.viewfinder" : "wave.3.right.circle.fill").resizable()
        .scaledToFit().frame(maxWidth: 200).foregroundStyle(light ? .yellow : .mint).symbolEffect(
          .bounce, value: result)
      Text(
        result
          ? (scan ? "Тестовый QR · 150 ₽" : "Терминал обнаружен")
          : (scan ? "Сканирование QR-кода" : "Поднесите телефон к терминалу")
      ).font(.title2.bold()).multilineTextAlignment(.center)
      Button(result ? "Повторить" : "Симулировать считывание") { result.toggle() }.buttonStyle(
        .bordered)
      Spacer()
      if scan {
        Toggle("Подсветка", isOn: $light)
      } else {
        Picker("Счёт", selection: $model.selected) {
          ForEach(model.accounts) { item in Text(item.name).tag(item.id) }
        }
        Button(hidden ? "Показать баланс" : model.account.balance.rubles) { hidden.toggle() }
      }
    }.padding(24).frame(maxWidth: .infinity).background(.black).foregroundStyle(.white).tint(.mint)
  }
}
#Preview("Светлая") { NavigationStack { BankTerminal() }.environment(BankViewModel()) }
#Preview("Тёмная") {
  NavigationStack { BankTerminal() }.environment(BankViewModel()).preferredColorScheme(.dark)
}
