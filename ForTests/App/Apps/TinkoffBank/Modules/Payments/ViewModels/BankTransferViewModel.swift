import Observation

/// Состояние листа перевода: поиск получателя, выбранный получатель и сумма.
@MainActor
@Observable
final class BankTransferViewModel {
  // MARK: - Constants

  private enum Constants {
    static let phoneDigitCount = 10
    static let defaultAmount = 100
  }

  // MARK: - Public Properties

  var query = ""
  var amount = Constants.defaultAmount
  var recipient: String?
  let contacts: [BankContact]

  /// Контакты, подходящие под запрос по имени или цифрам телефона.
  var filteredContacts: [BankContact] {
    guard !query.isEmpty else { return contacts }
    return contacts.filter { contact in
      contact.name.localizedCaseInsensitiveContains(query)
        || contact.phone.filter(\.isNumber).contains(query)
    }
  }

  /// Запрос похож на номер телефона и может быть получателем.
  var canUseQueryAsPhone: Bool {
    query.filter(\.isNumber).count >= Constants.phoneDigitCount
  }

  /// Номер из запроса в формате «+7 900 000-00-01», если в нём набралось десять цифр.
  var queryPhone: String? {
    guard canUseQueryAsPhone else { return nil }
    return BankContact.format(phone: String(query.filter(\.isNumber).suffix(Constants.phoneDigitCount)))
  }

  // MARK: - Initialization

  init(recipient: String? = nil, contacts: [BankContact] = BankContact.samples) {
    self.recipient = recipient
    self.contacts = contacts
  }
}
