import Resources
import SwiftUI

struct ConfirmationPopup: View {
  let title: String
  let subtitle: String
  let code: String
  
  let onClose: () -> Void
  let onConfrim: () -> Void

  var body: some View {
    VStack(spacing: .zero) {
      Colors.dsGrey.swiftUIColor
          .opacity(0.24)
          .frame(width: 45, height: 6)
          .clipShape(Capsule())
          .padding(.bottom, 10)
      
      Text(title)
        .multilineTextAlignment(.center)
        .font(.system(size: 24, weight: .medium))
        .foregroundColor(.white)
        .padding(.bottom, 4)
      
      Text(subtitle)
        .multilineTextAlignment(.center)
        .font(.system(size: 14, weight: .light))
        .foregroundColor(Colors.dsGrey.swiftUIColor)
        .padding(.bottom, 24)
      
      Text(code)
        .font(.system(size: 14, weight: .regular))
        .foregroundColor(.white)
        .padding(.horizontal, 12)
        .frame(height: 36)
        .background(Colors.dsGrey16.swiftUIColor)
        .cornerRadius(18)
        .padding(.bottom, 36)

      Button {
        onConfrim()
      } label: {
        HStack {
          Spacer()
          
          Text(L10n.Confirmation.Button.accept)
            .font(.system(size: 18))
            .foregroundColor(.white)
          
          Spacer()
        }
        .frame(height: 56)
        .background(Colors.dsBlue.swiftUIColor)
        .cornerRadius(16)
      }
      .padding(.bottom, 10)

      Button {
        onClose()
      } label: {
        HStack {
          Spacer()
          
          Text(L10n.Confirmation.Button.close)
            .font(.system(size: 18))
            .foregroundColor(.white)
          
          Spacer()
        }
        .frame(height: 56)
      }
    }
    .padding(.horizontal, 20)
    .padding(.top, 22)
    .padding(.bottom, 16)
    .background(
      RoundedRectangle(cornerRadius: 40)
        .fill(Colors.bgSecondary.swiftUIColor)
    )
    .padding(.horizontal, 8)
    .padding(.bottom, 32)
  }
}

