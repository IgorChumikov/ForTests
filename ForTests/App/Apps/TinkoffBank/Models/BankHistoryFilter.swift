import Foundation

/// Условия отбора операций на экране истории. `nil` в фильтре означает «все».
struct BankHistoryFilter: Equatable {
  var accountID: Int?
  var category: String?
  var query = ""
  var period = BankHistoryPeriod.month
}
