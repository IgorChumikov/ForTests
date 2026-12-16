import SwiftUI

@MainActor @Observable final class BankViewModel {
  var accounts = [
    BankAccount(
      id: 0, name: "Получка", balance: 5000, cards: ["1906", "1184", "2715", "9342"], bonus: 63),
    BankAccount(id: 1, name: "Основной", balance: 12800, cards: ["0724"]),
    BankAccount(id: 2, name: "Дебетовая карта", balance: 676695, cards: ["8844"]),
    BankAccount(id: 3, name: "Накопительный счёт", balance: 50000, icon: "house.fill"),
    BankAccount(id: 4, name: "Инвестиции", balance: 83, icon: "chart.line.uptrend.xyaxis"),
    BankAccount(id: 5, name: "Цифровой счёт", balance: 0, icon: "bitcoinsign.circle"),
    BankAccount(id: 6, name: "Платёжный счёт", balance: 120, cards: ["9392", "8373"]),
  ]
  var entries = [
    BankEntry(account: 0, title: "В другой банк", category: "Переводы", amount: -800),
    BankEntry(account: 0, title: "Пополнение", category: "Доходы", amount: 1487),
    BankEntry(account: 1, title: "Супермаркет", category: "Покупки", amount: -2400),
    BankEntry(
      account: 0, title: "Билеты", category: "Путешествия", amount: -10588,
      date: .now.addingTimeInterval(-172800)),
    BankEntry(
      account: 1, title: "Зарплата", category: "Доходы", amount: 68000,
      date: .now.addingTimeInterval(-604800)),
  ]
  var unread = 1
  func monthlyExpenses(index: Int?) -> [Int] {
    let rows = entries.filter { entry in
      entry.amount < 0 && (index == nil || entry.account == index)
        && Calendar.current.isDate(entry.date, equalTo: .now, toGranularity: .month)
    }
    return Dictionary(grouping: rows, by: \.category).values.map { group in
      group.reduce(0) { $0 - $1.amount }
    }.sorted(by: >)
  }
  var expanded = false
  var selected = 0
  var sheet: BankSheet?
  /// Получатель, выбранный до открытия листа перевода.
  var transferRecipient: String?
  func transfer(to recipient: String?) {
    transferRecipient = recipient
    sheet = .transfer
  }
  var notice: String?
  var favorites: Set<String> = []
  var cashbackAccount = 0
  var account: BankAccount { accounts[selected] }
  func move(amount: Int, source: Int?, recipient: String?) {
    guard amount > 0, amount <= 1_000_000 else {
      notice = "Введите сумму от 1 до 1 000 000 ₽"
      return
    }
    if let source {
      guard source != selected, accounts[source].balance >= amount else {
        notice = "Проверьте счёт и доступный остаток"
        return
      }
      accounts[source].balance -= amount
      entries.insert(
        BankEntry(
          account: source, title: recipient ?? account.name, category: "Переводы", amount: -amount),
        at: 0)
    }
    if recipient == nil {
      accounts[selected].balance += amount
      entries.insert(
        BankEntry(account: selected, title: "Пополнение", category: "Доходы", amount: amount), at: 0
      )
    }
    sheet = nil
    notice = "Демооперация выполнена на \(amount.rubles)"
  }
}
enum BankSheet: String, Identifiable, Hashable {
  case transfer, deposit, scan, pay
  var id: String { rawValue }
}
