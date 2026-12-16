import SwiftUI

@MainActor @Observable final class CityViewModel {
  var city = "Москва"
  let cities = ["Москва", "Санкт-Петербург", "Казань", "Екатеринбург", "Новосибирск"]
  var query = ""
  var coins = 0
  let prize = BankService(
    title: "Призы каждые 2 недели", icon: "gift.fill",
    subtitle: "Покупайте в Городе, получайте билеты и участвуйте в розыгрышах",
    tint: BankStyle.Colors.positive)
  let promoCodes = BankService(
    title: "Ваши промокоды", icon: "ticket.fill", subtitle: "Скидки партнёров на ваш выбор")
  let orders = BankService(title: "Заказы", icon: "bag.fill", subtitle: "Покупки и бронирования")
  let featured: BankCategory
  let categories: [BankCategory]
  let quickLinks = [
    BankService(title: "Путешествия", icon: "airplane", tint: BankStyle.Colors.decorOrange),
    BankService(title: "Афиша", icon: "theatermasks.fill", tint: .pink),
    BankService(title: "Отели", icon: "bed.double.fill", tint: BankStyle.Colors.decorOrange),
    BankService(title: "Призоград", icon: "gift.fill", tint: BankStyle.Colors.decorPurple),
    BankService(title: "Купить авто", icon: "car.fill", tint: .gray),
    BankService(title: "Рестораны", icon: "fork.knife", tint: .red),
  ]
  let shopping = [
    BankProduct(
      name: "Ёлка искусственная 180 см, литая", seller: "Зимний двор", price: 6982,
      oldPrice: 23000, points: 69, symbol: "tree.fill", tint: .green),
    BankProduct(
      name: "Телевизор 55\" 4K", seller: "Техно Маркет", price: 47485, points: 4748,
      symbol: "tv.fill", tint: .indigo),
    BankProduct(
      name: "Гирлянда «Звёздный дождь»", seller: "Зимний двор", price: 1290, oldPrice: 1990,
      points: 12, symbol: "sparkles", tint: BankStyle.Colors.decorOrange),
    BankProduct(
      name: "Наушники беспроводные", seller: "Техно Маркет", price: 8990, points: 449,
      symbol: "headphones", tint: .teal),
  ]
  let stores = [
    BankStore(name: "Гастроном", color: .red, cashback: 20, delivery: "20–50 мин"),
    BankStore(name: "Маркет", color: Color(red: 0.85, green: 0.1, blue: 0.15), cashback: 20, delivery: "70–150 мин"),
    BankStore(name: "Пятый угол", color: BankStyle.Colors.positive, cashback: 34, delivery: "20–35 мин"),
    BankStore(name: "Дом еды", color: .orange, cashback: 20, delivery: "17:08–17:38"),
  ]
  let groceries = [
    BankProduct(
      name: "Мандарины", seller: "Гастроном", price: 201, symbol: "circle.hexagongrid.fill",
      tint: .orange),
    BankProduct(
      name: "Яйцо куриное С0, 10 шт", seller: "Гастроном", price: 120, oldPrice: 139,
      symbol: "oval.portrait.fill", tint: .brown),
    BankProduct(
      name: "Лук репчатый", seller: "Гастроном", price: 44, symbol: "leaf.fill", tint: .green),
    BankProduct(
      name: "Молоко 3,2%", seller: "Маркет", price: 99, oldPrice: 115, symbol: "waterbottle.fill",
      tint: .blue),
  ]
  let delivery = BankService(
    title: "Ужин, завтрак и ещё немного", icon: "fork.knife",
    subtitle: "Закажите в Гастрономе с доставкой на дом", tint: BankStyle.Colors.positive)
  let lottery = BankService(
    title: "10 000 000 ₽ на счёт и другие призы в Призограде", icon: "banknote.fill",
    tint: BankStyle.Colors.positive)

  init() {
    featured = BankCategory(
      service: BankService(title: "Супермаркеты", icon: "basket.fill", tint: .orange),
      cashback: 34, fill: BankStyle.Colors.positive.opacity(0.1))
    categories = [
      BankCategory(
        service: BankService(title: "Топливо", icon: "fuelpump.fill"), cashback: 17,
        fill: BankStyle.Colors.accent.opacity(0.1)),
      BankCategory(
        service: BankService(title: "Шопинг", icon: "bag.fill", tint: BankStyle.Colors.decorPurple),
        cashback: 42, fill: BankStyle.Colors.decorPurple.opacity(0.16)),
    ]
  }

  var searchResults: [BankService] {
    let all = [featured.service] + categories.map(\.service) + quickLinks
    return all.filter { $0.title.localizedCaseInsensitiveContains(query) }
  }
}
