import SwiftUI

/// Получатель перевода.
struct BankContact: Identifiable, Hashable {
  var id: String { name }
  let name: String
  var phone = ""
  var symbol: String?
  var color = Color.gray
  /// Клиент банка: на аватаре показывается жёлтая метка.
  var isClient = true

  var initial: String { String(name.prefix(1)) }
}

// MARK: - Samples

extension BankContact {
  static let samples = [
    BankContact(
      name: "Себе",
      phone: "000 000 00 00",
      symbol: "person.fill",
      color: BankStyle.Colors.decorOrange
    ),
    BankContact(
      name: "Анна",
      phone: "000 000 00 01",
      symbol: "face.smiling.inverse",
      color: BankStyle.Colors.decorPurple
    ),
    BankContact(name: "Мария Петрова", phone: "000 000 00 02"),
    BankContact(name: "Дмитрий Иванов", phone: "000 000 00 03"),
    BankContact(name: "Виктор Смирнов", phone: "000 000 00 04", color: .teal, isClient: false),
    BankContact(name: "Татьяна", phone: "000 000 00 05", color: .indigo),
  ]
}
