import SwiftUI

/// Сервис или шаблон, который открывается из плиток «Платежей», «Города» и «Витрины».
struct BankService: Identifiable, Hashable {
  var id: String { title }
  let title: String
  let icon: String
  var subtitle: String?
  var tint = BankStyle.Colors.accent
  /// Если задан, сервис открывает существующий системный лист вместо экрана сервиса.
  var sheet: BankSheet?
}

struct BankServiceSection: Identifiable {
  var id: String { title }
  let title: String
  let services: [BankService]
  var showsAll = true
}
