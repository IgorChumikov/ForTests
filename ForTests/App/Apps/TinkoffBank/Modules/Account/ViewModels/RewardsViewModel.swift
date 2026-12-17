import Observation
import SwiftUI

/// Состояние экрана «Кэшбэк и бонусы»: поиск, категория, предложения, бренды и серия визитов.
@MainActor
@Observable
final class RewardsViewModel {
  // MARK: - Constants

  private enum Constants {
    /// Сколько дней подряд нужно заходить, чтобы получить подарок.
    static let streakLength = 5
    /// Дни, уже засчитанные до сегодняшнего визита.
    static let visitedDays = 1
  }

  // MARK: - Public Properties

  var query = ""
  /// Выбранная категория или `nil` для всех.
  var selectedCategory: String?
  let categories = RewardsViewModel.sampleCategories
  let dailyMarks = RewardsViewModel.sampleDailyMarks
  let clubMarks = RewardsViewModel.sampleClubMarks
  let streakLength = Constants.streakLength

  var offers: [BankRewardOffer] {
    offerSource.filter { offer in
      (selectedCategory == nil || offer.category == nil || offer.category == selectedCategory)
        && matchesQuery(offer.title)
    }
  }

  var brands: [BankBrand] {
    Self.sampleBrands.filter { brand in
      (selectedCategory == nil || brand.category == selectedCategory) && matchesQuery(brand.name)
    }
  }

  // MARK: - Private Properties

  private let offerSource: [BankRewardOffer]

  // MARK: - Initialization

  /// - Parameter monthName: Месяц в предложном падеже для заголовков предложений: «декабре».
  init(monthName: String = BankDemoDate.now().prepositionalMonthName()) {
    offerSource = Self.sampleOffers(monthName: monthName)
  }

  // MARK: - Public Methods

  /// Выбирает категорию или снимает выбор при повторном нажатии.
  func toggleCategory(_ category: String) {
    selectedCategory = selectedCategory == category ? nil : category
  }

  /// Число закрашенных делений серии: сегодняшний визит засчитывается после получения бонуса.
  func visitedDays(isTodayClaimed: Bool) -> Int {
    min(streakLength, Constants.visitedDays + (isTodayClaimed ? 1 : 0))
  }

  // MARK: - Private Methods

  private func matchesQuery(_ text: String) -> Bool {
    query.isEmpty || text.localizedCaseInsensitiveContains(query)
  }
}

// MARK: - Samples

extension RewardsViewModel {
  static let sampleCategories = [
    BankRewardCategory(title: "Еда", icon: "fork.knife"),
    BankRewardCategory(title: "Путешествия", icon: "airplane"),
    BankRewardCategory(title: "Авто", icon: "car.fill"),
    BankRewardCategory(title: "Красота и уход", icon: "scissors"),
    BankRewardCategory(title: "Здоровье", icon: "cross.case.fill"),
    BankRewardCategory(title: "Дом", icon: "house.fill"),
  ]

  static let sampleDailyMarks = [
    BankMark(symbol: "heart.fill", color: .pink),
    BankMark(symbol: "cup.and.saucer.fill", color: Color(white: 0.15)),
    BankMark(symbol: "tshirt.fill", color: .cyan),
    BankMark(symbol: "headphones", color: .blue),
  ]

  static let sampleClubMarks = [
    BankMark(symbol: "sparkle", color: .red),
    BankMark(symbol: "film.fill", color: Color(white: 0.15)),
    BankMark(symbol: "wineglass.fill", color: .indigo),
    BankMark(symbol: "airplane", color: Color(red: 0.05, green: 0.2, blue: 0.35)),
  ]

  static let sampleBrands = [
    BankBrand(
      name: "Маркет у дома",
      category: "Еда",
      cashback: "10%",
      mark: BankMark(symbol: "basket.fill", color: .green)
    ),
    BankBrand(
      name: "Фермерская лавка",
      category: "Еда",
      cashback: "300 ₽",
      mark: BankMark(symbol: "carrot.fill", color: .green)
    ),
    BankBrand(
      name: "Билеты онлайн",
      category: "Путешествия",
      cashback: "20%",
      mark: BankMark(symbol: "airplane", color: .cyan)
    ),
    BankBrand(
      name: "АЗС рядом",
      category: "Авто",
      cashback: "10%",
      mark: BankMark(symbol: "fuelpump.fill", color: .blue)
    ),
    BankBrand(
      name: "Салон красоты",
      category: "Красота и уход",
      cashback: "15%",
      mark: BankMark(symbol: "scissors", color: .pink)
    ),
    BankBrand(
      name: "Аптека",
      category: "Здоровье",
      cashback: "5%",
      mark: BankMark(symbol: "pills.fill", color: .mint)
    ),
    BankBrand(
      name: "Всё для дома",
      category: "Дом",
      cashback: "7%",
      mark: BankMark(symbol: "sofa.fill", color: .orange)
    ),
    BankBrand(
      name: "Кофейня",
      category: "Еда",
      cashback: "12%",
      mark: BankMark(symbol: "cup.and.saucer.fill", color: .brown)
    ),
  ]

  static func sampleOffers(monthName: String) -> [BankRewardOffer] {
    [
      BankRewardOffer(
        title: String(localized: "Повышенный кэшбэк\nв \(monthName)"),
        category: "Еда",
        marks: [
          BankMark(symbol: "bag.fill", color: .purple),
          BankMark(symbol: "cart.fill", color: .green),
          BankMark(symbol: "leaf.fill", color: .red),
          BankMark(symbol: "gift.fill", color: .pink),
        ]
      ),
      BankRewardOffer(
        title: String(localized: "Повышенный кэшбэк\nна топливо"),
        category: "Авто",
        marks: [BankMark(symbol: "fuelpump.fill", color: BankStyle.Colors.accent)]
      ),
      BankRewardOffer(
        title: String(localized: "Бонусы за участие\nв промоакциях"),
        marks: [BankMark(symbol: "gift.fill", color: BankStyle.Colors.accent)]
      ),
    ]
  }
}
