import SwiftUI

enum BankStyle {
  enum Colors {
    static let accent = Color.indigo
    static let surface = Color(.secondarySystemGroupedBackground)
    static let canvas = Color(.systemGroupedBackground)
    static let inset = Color.secondary.opacity(0.09)
  }
  enum Typography {
    static let heading = Font.title3.bold()
    static let amount = Font.title2.bold().monospacedDigit()
  }
  enum Spacing {
    static let small: CGFloat = 8
    static let medium: CGFloat = 12
    static let page: CGFloat = 16
  }
  enum CornerRadius {
    static let panel: CGFloat = 22
    static let tile: CGFloat = 14
  }
  enum Shadows {
    static let color = Color.black.opacity(0.07)
    static let radius: CGFloat = 9
  }
  enum Icons {
    static let transfer = "arrow.up.right"
    static let topUp = "plus"
    static let scan = "qrcode.viewfinder"
    static let pay = "wave.3.right"
  }
}
