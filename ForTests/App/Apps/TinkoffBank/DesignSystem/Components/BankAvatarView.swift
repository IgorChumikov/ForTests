import SwiftUI

/// Аватар пользователя: фото из ресурсов модуля или значок-заглушка, если фото нет.
///
/// Фото загружается по имени, а не через сгенерированный символ ресурса: модуль собирается
/// и в цели ForTests, где каталога ресурсов банка нет.
struct BankAvatarView: View {
  // MARK: - Constants

  private enum Constants {
    static let photoName = "ProfileAvatar"
  }

  // MARK: - Public Properties

  let size: CGFloat

  // MARK: - Body

  var body: some View {
    Group {
      if let photo = UIImage(named: Constants.photoName) {
        Image(uiImage: photo)
          .resizable()
          .scaledToFill()
      } else {
        Image(systemName: "person.crop.circle.fill")
          .resizable()
          .symbolRenderingMode(.palette)
          .foregroundStyle(.white, BankStyle.Colors.accent.gradient)
      }
    }
    .frame(width: size, height: size)
    .clipShape(.circle)
    .accessibilityHidden(true)
  }
}

#Preview {
  HStack {
    BankAvatarView(size: 44)
    BankAvatarView(size: 110)
  }
}
