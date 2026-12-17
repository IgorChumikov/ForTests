import Foundation

/// Откуда пополняется счёт: со своего счёта или из другого банка.
enum BankDepositSource: Hashable {
  case account(id: Int)
  case otherBank

  /// Счёт-источник для `BankViewModel.deposit(amount:fromAccountID:)`.
  var accountID: Int? {
    switch self {
    case .account(let id): id
    case .otherBank: nil
    }
  }
}
