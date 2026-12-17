import Foundation

/// Операции одного календарного дня для секции истории.
struct BankEntryDay: Identifiable, Hashable {
  /// Начало дня.
  let date: Date
  let entries: [BankEntry]

  var id: Date { date }

  /// Итог дня без переводов между своими счетами.
  var total: Int {
    entries.filter { !$0.isInternalTransfer }.reduce(0) { $0 + $1.amount }
  }
}
