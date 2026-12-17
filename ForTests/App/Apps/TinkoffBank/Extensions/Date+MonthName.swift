import Foundation

extension Date {
  /// Название месяца в предложном падеже: «в декабре» → «декабре».
  ///
  /// `DateFormatter` не умеет склонять месяцы в предложном падеже, поэтому формы заданы явно
  /// и вынесены в String Catalog.
  func prepositionalMonthName(calendar: Calendar = Calendar(identifier: .gregorian)) -> String {
    let month = calendar.component(.month, from: self)
    return Self.prepositionalMonths[month - 1]
  }

  /// Название месяца в именительном падеже с заглавной буквы: «Декабрь».
  func standaloneMonthName(calendar: Calendar = Calendar(identifier: .gregorian)) -> String {
    let formatter = DateFormatter()
    formatter.calendar = calendar
    formatter.locale = BankAppLanguage.current.locale
    formatter.setLocalizedDateFormatFromTemplate("LLLL")
    return formatter.string(from: self).capitalized(with: formatter.locale)
  }

  /// Вычисляется заново, чтобы месяцы переводились на язык, выбранный в приложении.
  private static var prepositionalMonths: [String] { [
    String(localized: "январе", comment: "Месяц в предложном падеже: «в январе»"),
    String(localized: "феврале", comment: "Месяц в предложном падеже: «в феврале»"),
    String(localized: "марте", comment: "Месяц в предложном падеже: «в марте»"),
    String(localized: "апреле", comment: "Месяц в предложном падеже: «в апреле»"),
    String(localized: "мае", comment: "Месяц в предложном падеже: «в мае»"),
    String(localized: "июне", comment: "Месяц в предложном падеже: «в июне»"),
    String(localized: "июле", comment: "Месяц в предложном падеже: «в июле»"),
    String(localized: "августе", comment: "Месяц в предложном падеже: «в августе»"),
    String(localized: "сентябре", comment: "Месяц в предложном падеже: «в сентябре»"),
    String(localized: "октябре", comment: "Месяц в предложном падеже: «в октябре»"),
    String(localized: "ноябре", comment: "Месяц в предложном падеже: «в ноябре»"),
    String(localized: "декабре", comment: "Месяц в предложном падеже: «в декабре»"),
  ] }
}
