import ComposableArchitecture
import FullscreenPopup
import Resources
import SwiftUI

public struct CameraView: View {
  @Perception.Bindable var store: StoreOf<CameraReducer>

  public init(store: StoreOf<CameraReducer>) {
    self.store = store
  }
  
  public var body: some View {
    WithPerceptionTracking {
      ZStack {
        Colors.bgSecondary.swiftUIColor
        
        VStack(spacing: 16) {
          Text(L10n.Camera.Mock.title)
          
          Text(L10n.Camera.Mock.subtitle)
            .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 20)
        .foregroundColor(.white)
      }
      .ignoresSafeArea()
      .fullscreenPopup(
        isPresented: $store.showConfirmationPopup,
        contentView: {
          ConfirmationPopup(
            title: L10n.Camera.Confirmation.title,
            subtitle: L10n.Camera.Confirmation.subtitle,
            code: "8TPWakvWw4...ebzsbtUaHr",
            onClose: { store.send(.onClosePopupTapped) },
            onConfrim: { store.send(.onConfirmTapped) }
          )
        }
      )
      .onShake {
        store.send(.onShake)
      }
    }
  }
}

#Preview {
  CameraView(
    store: Store(
      initialState: CameraReducer.State()
    ) {
      CameraReducer()
    }
  )
}
