import Foundation

extension String {
  /// Перевод на язык, выбранный в приложении, а не в системе.
  ///
  /// Повторяет сигнатуру `String(localized:)`, поэтому Xcode по-прежнему собирает строки
  /// в String Catalog, а вызовы в коде остаются привычными.
  init(localized keyAndValue: String.LocalizationValue, comment: StaticString? = nil) {
    self.init(
      localized: LocalizedStringResource(
        keyAndValue,
        locale: BankAppLanguage.current.locale,
        comment: comment
      )
    )
  }

  /// Перевод данных — названий счетов, операций, сервисов — по ключу String Catalog.
  ///
  /// Если перевода нет, например у имени контакта или суммы, возвращается сама строка.
  var bankTranslated: String {
    let language = BankAppLanguage.current
    guard language != .russian, !isEmpty else { return self }
    return String(
      localized: LocalizedStringResource(String.LocalizationValue(self), locale: language.locale)
    )
  }
}
