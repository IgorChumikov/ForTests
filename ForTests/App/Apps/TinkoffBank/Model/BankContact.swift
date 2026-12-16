import SwiftUI

struct BankContact: Identifiable, Hashable {
  var id: String { name }
  let name: String
  var symbol: String?
  var color = Color.gray
  /// Клиент банка: на аватаре показывается жёлтая метка.
  var isClient = true
  var initial: String { String(name.prefix(1)) }
}
