import ComposableArchitecture
import Resources
import SwiftUI

public struct QRCodeView: View {
  let store: StoreOf<QRCodeReducer>

  public init(store: StoreOf<QRCodeReducer>) {
    self.store = store
  }
  
  public var body: some View {
    WithPerceptionTracking {
      mainContent
        .background(Colors.bgPrimary.swiftUIColor)
        .onAppear {
          store.send(.onAppear)
        }
    }
  }
  
  private var mainContent: some View {
    VStack(spacing: .zero) {
      HStack {
        Images.share.swiftUIImage
        
        Spacer()
        
        Images.close.swiftUIImage
      }
      .overlay(
        Text(L10n.QrCode.Receive.title)
          .font(.system(size: 16))
          .foregroundColor(.white)
      )
      .overlay(
        HStack {
          Images.done.swiftUIImage
          
          Text(L10n.QrCode.Copy.Address.title)
            .font(.system(size: 14))
            .foregroundColor(.white)
        }
          .padding(.leading, 6)
          .padding(.trailing, 12)
          .padding(.vertical, 8)
          .background(
            RoundedRectangle(cornerRadius: 28)
              .fill(Color(0x2E82F7))
          )
          .opacity(store.isAnimationActive ? 1 : 0)
      )
      .padding(.horizontal, 20)
      
      Text(store.username)
        .foregroundStyle(
          .linearGradient(
            colors: [
              Colors.dsBlue.swiftUIColor,
              Color(0x29FFF4)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
          )
        )
        .font(.system(size: 18, weight: .regular))
        .padding(.top, 80)
      
      if let qrImage = store.qrImage {
        qrImage
          .interpolation(.none)
          .resizable()
          .frame(
            width: Constants.qrCodeSide,
            height: Constants.qrCodeSide
          )
          .padding(30)
          .overlay(
            RoundedRectangle(cornerRadius: 64.0)
              .stroke(
                Colors.dsGrey.swiftUIColor.opacity(0.24),
                lineWidth: 1
              )
          )
          .padding(.top, 24)
      }
      
      Images.coins.swiftUIImage
        .padding(.top, 28)
      
      Text(L10n.QrCode.Currencies.title)
        .font(.system(size: 16))
        .foregroundColor(.white)
        .padding(.top, 4)
      
      Text(L10n.QrCode.Description.subtitle)
        .font(.system(size: 12))
        .foregroundColor(Colors.dsGrey.swiftUIColor)
        .padding(.top, 4)
      
      HStack(spacing: 8) {
        Text(store.walletAddress)
          .font(.system(size: 14))
          .foregroundColor(.white)
        
        Images.copy.swiftUIImage
      }
      .padding(.horizontal, 12)
      .padding(.vertical, 8)
      .background(
        RoundedRectangle(cornerRadius: 28)
          .fill(Colors.dsGrey16.swiftUIColor)
      )
      .padding(.top, 12)
      .onTapGesture {
        UIPasteboard.general.string = store.walletAddress
        if !store.isAnimationActive {
          store.send(.onCopyWalletAddressTapped, animation: Constants.animation)
        }
      }
      
      Spacer()
    }
  }
}

enum Constants {
  static var qrCodeSide: CGFloat { 239.0 }
  static var animation: Animation { .linear(duration: 0.5) }
}

#Preview {
  QRCodeView(
    store: Store(
      initialState: QRCodeReducer.State()
    ) {
      QRCodeReducer()
    }
  )
}
