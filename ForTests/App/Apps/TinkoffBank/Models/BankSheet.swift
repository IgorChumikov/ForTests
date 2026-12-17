import Foundation

/// Модальные листы, которые открываются поверх таб-бара.
enum BankSheet: Identifiable, Hashable {
  /// Перевод; если получатель известен заранее, экран выбора пропускается.
  case transfer(recipient: String?)
  case deposit
  case scan
  case pay
  /// Экран карты по последним цифрам номера.
  case card(digits: String)

  var id: String {
    switch self {
    case .transfer(let recipient): "transfer-\(recipient ?? "")"
    case .deposit: "deposit"
    case .scan: "scan"
    case .pay: "pay"
    case .card(let digits): "card-\(digits)"
    }
  }
}
