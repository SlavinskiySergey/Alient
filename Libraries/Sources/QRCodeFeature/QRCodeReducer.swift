import ComposableArchitecture
import FeedbackGeneratorClient
import QRCodeClient
import Resources
import SwiftUICore
import UIKit

@Reducer
public struct QRCodeReducer: Sendable {
  public enum Action {
    case cancelAnimation
    case onAppear
    case onCopyWalletAddressTapped
  }

  @ObservableState
  public struct State: Equatable {
    let walletAddress = "8TZLxqVmNf3...zAYnbtQgXp"
    let username = "@kirillavery"
    var qrImage: Image?
    var isAnimationActive: Bool = false
    
    public init() {}
  }
  
  @Dependency(\.continuousClock) var clock
  @Dependency(\.feedbackGenerator) var feedbackGenerator
  @Dependency(\.qrCodeClient) var qrCodeClient
  
  public init() {}

  public var body: some ReducerOf<Self> {
    coreReducer
  }

  @ReducerBuilder<State, Action>
  private var coreReducer: some ReducerOf<Self> {
    Reduce {
      state,
      action in
      switch action {
      case .cancelAnimation:
        state.isAnimationActive = false
        return .none
        
      case .onAppear:
        guard state.qrImage == nil else { return .none }
        do {
          state.qrImage = try qrCodeClient.generate(
            QRCodeParams(
              content: state.walletAddress,
              width: Constants.qrCodeSide,
              contentColor: UIColor.white.cgColor,
              backgroundColor: Colors.bgPrimary.color.cgColor,
              icon: Images.solanaIcon.image.cgImage
            )
          )
        } catch {
          print("failed to generate qr code: \(error)")
        }
        return .none
        
      case .onCopyWalletAddressTapped:
        state.isAnimationActive = true
        return .run { send in
          await self.feedbackGenerator.selectionChanged()
          try await self.clock.sleep(for: .seconds(3))
          await send(.cancelAnimation, animation: Constants.animation)
        }
      }
    }
  }
}
