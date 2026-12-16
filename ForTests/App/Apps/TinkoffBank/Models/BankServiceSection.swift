import Foundation

/// Группа сервисов с заголовком, например «Переводы» или «Платежи».
struct BankServiceSection: Identifiable {
  var id: String { title }
  let title: String
  let services: [BankService]
  var showsAllButton = true
}
