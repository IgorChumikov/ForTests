import Foundation

/// Период, за который показываются операции в истории.
enum BankHistoryPeriod: CaseIterable, Hashable {
  case today
  case month
  case all
}
