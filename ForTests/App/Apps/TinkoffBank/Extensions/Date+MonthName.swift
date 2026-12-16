import Foundation

extension Date {
  /// Название месяца в предложном падеже: «в декабре» → «декабре».
  ///
  /// `DateFormatter` не умеет склонять месяцы в предложном падеже, поэтому формы заданы явно.
  func prepositionalMonthName(calendar: Calendar = Calendar(identifier: .gregorian)) -> String {
    let month = calendar.component(.month, from: self)
    return Self.prepositionalMonths[month - 1]
  }

  private static let prepositionalMonths = [
    "январе", "феврале", "марте", "апреле", "мае", "июне",
    "июле", "августе", "сентябре", "октябре", "ноябре", "декабре",
  ]
}
