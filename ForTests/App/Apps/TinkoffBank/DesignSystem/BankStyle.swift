import SwiftUI

/// Дизайн-токены демо-банка: цвета, типографика, отступы, размеры, радиусы, анимации и тени.
///
/// Источники значений перечислены в `THIRD_PARTY_NOTICES.md`.
enum BankStyle {
  // MARK: - Colors

  enum Colors {
    /// TinkoffASDKUI, акцентный синий #428BF9.
    static let accent = Color(red: 66 / 255, green: 139 / 255, blue: 249 / 255)
    static let surface = Color(.secondarySystemGroupedBackground)
    /// TinkoffASDKUI, фон #F6F7F8 в светлой теме.
    static let canvas = Color(
      uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
          ? .systemGray6
          : UIColor(red: 246 / 255, green: 247 / 255, blue: 248 / 255, alpha: 1)
      }
    )
    /// Основной фон экранов без подложки: чат и «Витрина».
    static let page = Color(.systemBackground)
    /// TinkoffASDKUI, жёлтый #FFDD2D.
    static let brand = Color(red: 1, green: 221 / 255, blue: 45 / 255)
    static let gift = Color.purple
    static let pro = Color.green
    static let reward = Color(white: 0.22)
    static let inset = Color.secondary.opacity(0.09)
    static let chart: [Color] = [.cyan, .orange, .pink, .yellow, .blue, .gray]
    /// Доли доходов: от тёмного бирюзового к светлому.
    static let incomeChart: [Color] = [Color(red: 0.16, green: 0.5, blue: 0.52), .cyan, .mint]
    static let card: [Color] = [.teal, .blue, Color(white: 0.19), .black, .brown, positive]
    static let partners: [Color] = [.red, .orange, .black]
    /// Taiga UI `--tui-const-green`.
    static let positive = Color(red: 0, green: 185 / 255, blue: 45 / 255)
    /// Taiga UI `--tui-const-purple`.
    static let decorPurple = Color(red: 208 / 255, green: 143 / 255, blue: 1)
    /// Taiga UI `--tui-const-orange`.
    static let decorOrange = Color(red: 1, green: 183 / 255, blue: 76 / 255)
    /// Taiga UI `--tui-const-red`.
    static let negative = Color(red: 245 / 255, green: 34 / 255, blue: 34 / 255)
    /// Светлый контейнер предложенных шаблонов, Taiga UI `--tui-status-info-pale`.
    static let infoPale = accent.opacity(0.12)
    /// Плашка кэшбэка и текст на ней.
    static let cashback = Color(red: 0.74, green: 0.93, blue: 0.38)
    static let cashbackText = Color(red: 0.1, green: 0.22, blue: 0.08)
    static let cityHero = [
      Color(red: 0.13, green: 0.42, blue: 0.22),
      Color(red: 0.05, green: 0.24, blue: 0.13),
    ]
    static let showcaseHero = [Color(white: 0.2), Color.black]
    static let secondaryOnDark = Color.white.opacity(0.7)
    static let illustrationGray = Color(white: 0.78)
  }

  // MARK: - Typography

  enum Typography {
    /// Taiga UI heading-mobile-l.
    static let pageTitle = Font.title.bold()
    /// Taiga UI heading-mobile-m, 20 pt.
    static let heading = Font.title3.bold()
    /// Taiga UI heading-mobile-s, 17 pt.
    static let cardTitle = Font.headline
    static let title = Font.subheadline.bold()
    static let action = Font.body.bold()
    static let amount = Font.headline.monospacedDigit()
    /// Taiga UI body-m, 15 pt.
    static let body = Font.subheadline
    /// Taiga UI body-s, 13 pt.
    static let label = Font.footnote
    static let detail = Font.footnote
    /// Taiga UI caps-s, 13 pt.
    static let overline = Font.footnote.weight(.medium)
    static let caption = Font.caption
    static let small = Font.caption2
    static let micro = Font.custom("HelveticaNeue-Bold", size: 9, relativeTo: .caption2)
  }

  // MARK: - Spacing

  /// Отступы между элементами и внутри контейнеров.
  enum Spacing {
    static let tiny: CGFloat = 4
    static let compact: CGFloat = 6
    static let small: CGFloat = 8
    static let regular: CGFloat = 10
    static let medium: CGFloat = 12
    static let inset: CGFloat = 14
    static let page: CGFloat = 16
    static let headerTop: CGFloat = 18
  }

  // MARK: - Size

  /// Фиксированные размеры элементов.
  enum Size {
    static let avatar: CGFloat = 34
    static let tileButton: CGFloat = 42
    static let thumbnail: CGFloat = 44
    static let mark: CGFloat = 29
    static let story: CGFloat = 88
    static let summary: CGFloat = 94
    static let shortcutWidth: CGFloat = 88
    static let shortcutHeight: CGFloat = 80
    static let contact: CGFloat = 52
    static let contactBadge: CGFloat = 12
    static let chip: CGFloat = 48
    static let field: CGFloat = 48
    static let iconTile: CGFloat = 60
    static let navigationBar: CGFloat = 44
    static let collapse: CGFloat = 56
    static let featureCompact: CGFloat = 116
    static let featureRegular: CGFloat = 152
    static let category: CGFloat = 104
    static let store: CGFloat = 72
    static let productLarge: CGFloat = 164
    static let productSmall: CGFloat = 124
    static let heroCity: CGFloat = 380
    static let heroShowcase: CGFloat = 360
    static let chatAvatar: CGFloat = 28
    static let chatHeaderAvatar: CGFloat = 38
    static let bubbleWidthRatio: CGFloat = 0.8
    static let button: CGFloat = 52
    static let compactButton: CGFloat = 36
  }

  // MARK: - Corner Radius

  enum CornerRadius {
    static let card: CGFloat = 6
    static let tile: CGFloat = 12
    static let chip: CGFloat = 16
    static let bubble: CGFloat = 18
    static let panel: CGFloat = 19
    static let large: CGFloat = 20
    static let sheet: CGFloat = 24
  }

  // MARK: - Motion

  enum Motion {
    /// Taiga UI expressive-standard, 300 мс.
    static let expand = Animation.timingCurve(0.4, 0.1, 0.2, 1, duration: 0.3)
    /// Taiga UI duration-fast, 150 мс.
    static let fade = Animation.easeInOut(duration: 0.15)
    /// Пружина без заметного отскока для переключателей и раскрытия списков.
    static let toggle = Animation.spring(duration: 0.4, bounce: 0.12)
  }

  // MARK: - Shadows

  enum Shadows {
    static let offset: CGFloat = 5
    static let color = Color.black.opacity(0.055)
    static let radius: CGFloat = 12
  }

  // MARK: - Icons

  enum Icons {
    static let transfer = "arrowshape.right.fill"
    static let topUp = "plus"
    static let scan = "qrcode.viewfinder"
    static let pay = "wave.3.right"
  }
}
