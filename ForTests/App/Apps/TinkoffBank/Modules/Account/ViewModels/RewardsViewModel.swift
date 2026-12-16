import Observation

/// Фильтрация предложений на экране «Кэшбэк и бонусы».
@MainActor
@Observable
final class RewardsViewModel {
  // MARK: - Public Properties

  var query = ""
  /// Выбранная категория или `nil` для всех.
  var selectedCategory: String?
  let categories = ["Еда", "Путешествия", "Авто", "Красота"]

  var offers: [String] {
    Self.allOffers.filter { offer in
      (selectedCategory.map(offer.hasPrefix) ?? true)
        && (query.isEmpty || offer.localizedCaseInsensitiveContains(query))
    }
  }

  // MARK: - Private Properties

  private static let allOffers = ["Еда · 5%", "Авто · 7%", "Путешествия · 10%", "Красота · 3%"]
}
