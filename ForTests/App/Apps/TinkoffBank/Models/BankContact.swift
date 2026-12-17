import SwiftUI

/// Получатель перевода.
struct BankContact: Identifiable, Hashable {
  // MARK: - Constants

  private enum Constants {
    static let countryCode = "+7"
    static let phoneDigitCount = 10
  }

  // MARK: - Public Properties

  var id: String { name }
  let name: String
  /// Номер без кода страны: десять цифр, пробелы допустимы.
  var phone = ""
  /// Сколько ещё номеров сохранено у контакта.
  var extraPhoneCount = 0
  var symbol: String?
  var color = Color.gray
  /// Клиент банка: на аватаре показывается жёлтая метка.
  var isClient = true

  /// Первая буква имени на языке приложения: «М» или «M».
  var initial: String { String(name.bankTranslated.prefix(1)) }

  /// Первые буквы первых двух слов имени: «Мария Петрова» → «МП», на английском «MP».
  var initials: String {
    name.bankTranslated.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined().uppercased()
  }

  /// Номер для списка: «+7 900 000-00-01».
  var formattedPhone: String { Self.format(phone: phone) }

  // MARK: - Public Methods

  /// Форматирует десять цифр номера как «+7 900 000-00-01»; иначе возвращает номер как есть.
  static func format(phone: String) -> String {
    let digits = Array(phone.filter(\.isNumber))
    guard digits.count == Constants.phoneDigitCount else { return "\(Constants.countryCode) \(phone)" }
    let part = { (range: Range<Int>) in String(digits[range]) }
    return "\(Constants.countryCode) \(part(0..<3)) \(part(3..<6))-\(part(6..<8))-\(part(8..<10))"
  }
}

// MARK: - Samples

extension BankContact {
  /// Частые получатели для ленты на вкладке «Платежи».
  static let frequent = Array(samples.prefix(6))

  /// Вымышленные контакты. Номера только показываются в списке: приложение по ним не звонит и не пишет.
  static let samples = [
    BankContact(
      name: "Себе",
      phone: "915 274 18 63",
      symbol: "person.fill",
      color: BankStyle.Colors.decorOrange
    ),
    BankContact(
      name: "Анна",
      phone: "926 481 07 39",
      extraPhoneCount: 2,
      symbol: "face.smiling.inverse",
      color: BankStyle.Colors.decorPurple
    ),
    BankContact(name: "Мария Петрова", phone: "903 652 44 18"),
    BankContact(name: "Дмитрий Иванов", phone: "968 117 90 25"),
    BankContact(name: "Виктор Смирнов", phone: "977 340 62 81", color: .teal, isClient: false),
    BankContact(name: "Татьяна", phone: "916 805 23 47", color: .indigo),
    BankContact(name: "Алексей Кузнецов", phone: "985 216 74 09", extraPhoneCount: 1),
    BankContact(name: "Елена Соколова", phone: "925 538 61 92"),
    BankContact(name: "Игорь Морозов", phone: "909 774 30 56", isClient: false),
    BankContact(name: "Ольга Волкова", phone: "964 192 85 13"),
    BankContact(name: "Сергей Новиков", phone: "999 403 27 68"),
    BankContact(name: "Наталья Лебедева", phone: "917 650 19 34"),
    BankContact(name: "Павел Козлов", phone: "929 381 46 75"),
    BankContact(name: "Ксения Орлова", phone: "958 027 63 41"),
    BankContact(name: "Михаил Фёдоров", phone: "906 495 72 80", extraPhoneCount: 2),
  ]
}
