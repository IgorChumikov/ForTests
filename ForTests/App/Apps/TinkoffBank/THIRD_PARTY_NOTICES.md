# Сторонние материалы в «Банк Демо»

Учебный прототип на SwiftUI. Все данные тестовые. Банковские SDK и сетевые сервисы к приложению не подключены.

## Параметры, адаптированные в DesignSystem/BankStyle.swift

Локальные копии условий прилагаются для [TinkoffASDKUI](TinkoffASDKUI-License.txt) и [Apache-2.0](Apache-2.0.txt).

- Цвета #428BF9, #F6F7F8 и #FFDD2D взяты из палитры TinkoffASDKUI и записаны как значения SwiftUI Color. Для ночной темы используется системный фон. [ASDKColors.swift, Ivan Glushko](https://raw.githubusercontent.com/tinkoff-mobile-tech/tinkoff-asdk-ios/07264583b57baff2f2f8f38e1063dea3feef108d/TinkoffASDKUI/TinkoffASDKUI/Colors/ASDKColors.swift) · [Условия TinkoffASDKUI](https://raw.githubusercontent.com/tinkoff-mobile-tech/tinkoff-asdk-ios/07264583b57baff2f2f8f38e1063dea3feef108d/TinkoffASDKUI/License.txt)
- Кривая expressive-standard и длительность 300 мс перенесены в Animation.timingCurve для раскрытия счетов. При включённом Reduce Motion переход выполняется сразу. Для тени взято смещение 5 пунктов, радиус и прозрачность подобраны для SwiftUI. [Анимация](https://unpkg.com/@taiga-ui/design-tokens@0.336.0/palette/animation.css) · [Тени](https://unpkg.com/@taiga-ui/design-tokens@0.336.0/palette/shadow.css) · [Метаданные пакета 0.336.0, Apache-2.0](https://registry.npmjs.org/@taiga-ui/design-tokens/0.336.0)

- Для вкладок «Платежи», «Город», «Чат» и «Витрина» из пакета @taiga-ui/design-tokens 0.336.0 (Apache-2.0) взяты значения цветов `--tui-const-green` #00B92D, `--tui-const-purple` #D08FFF, `--tui-const-orange` #FFB74C и `--tui-const-red` #F52222, а также шкала мобильной типографики iOS (30/20/17/15/13/12 pt), сопоставленная со стилями Dynamic Type, и длительность 150 мс для плавных переходов. [palette/light.css](https://unpkg.com/@taiga-ui/design-tokens@0.336.0/palette/light.css) · [angular/fonts/mobile.less](https://unpkg.com/@taiga-ui/design-tokens@0.336.0/angular/fonts/mobile.less)
- Иллюстрации новых вкладок собраны из SF Symbols ([условия использования Apple](https://developer.apple.com/sf-symbols/)). Логотипы магазинов, фотографии товаров и 3D-рендеры со скриншотов не переносились; названия партнёров, контакты и тексты сообщений вымышлены.

## Источники для изучения

- [Tinkoff Technologies](https://github.com/tinkoff) и [Tinkoff Mobile Tech](https://github.com/tinkoff-mobile-tech). Системные шрифты, состояния кнопок, Asset Catalog и анимации изучены по [ASDK UI](https://github.com/tinkoff-mobile-tech/tinkoff-asdk-ios) и [TinkoffID-iOS](https://github.com/tinkoff-mobile-tech/TinkoffID-iOS). [Условия TinkoffID](https://raw.githubusercontent.com/tinkoff-mobile-tech/TinkoffID-iOS/88f7b0142101150f7450d5ef7e0965348a06a180/LICENSE) отдельно регулируют использование товарных знаков.
- [tisdk-ios](https://github.com/tinkoff-mobile-tech/tisdk-ios) · [Apache-2.0](https://raw.githubusercontent.com/tinkoff-mobile-tech/tisdk-ios/a1c5679bace50216ff681a5067fa3148aac41a11/LICENSE).
- [Taiga UI](https://taiga-ui.dev/) · [Исходники](https://github.com/taiga-family/taiga-ui) · [Apache-2.0](https://raw.githubusercontent.com/taiga-family/taiga-ui/5cb9c0b4620553e2555c4ad151f70fc24b5ef6c5/LICENSE) · [Отдельные условия пакета иконок, ISC с атрибуцией Feather/MIT](https://raw.githubusercontent.com/taiga-family/taiga-ui/5cb9c0b4620553e2555c4ad151f70fc24b5ef6c5/projects/icons/LICENSE).
- [Брендбук](https://grants.tinkoff.ru/about/brand/) был недоступен. Фирменные изображения, SVG, шрифты и каталоги ресурсов из перечисленных источников в проект не переносились.

Компоненты написаны для SwiftUI. Иллюстрации карточек используют системные SF Symbols через Image(systemName:). Знаки партнёров демонстрационные.
