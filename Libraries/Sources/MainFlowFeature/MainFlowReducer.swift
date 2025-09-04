import ComposableArchitecture
import CameraFeature
import QRCodeFeature

@Reducer
public struct MainFlowReducer {
  public enum Action {
    case camera(CameraReducer.Action)
    case qrCode(QRCodeReducer.Action)
  }

  @ObservableState
  public struct State: Equatable {
    var camera = CameraReducer.State()
    var qrCode = QRCodeReducer.State()
    
    public init() {}
  }

  public init() {}

  public var body: some ReducerOf<Self> {
    CombineReducers {
      Scope(state: \.camera, action: \.camera) {
        CameraReducer()
      }

      Scope(state: \.qrCode, action: \.qrCode) {
        QRCodeReducer()
      }

      coreReducer
    }
  }

  @ReducerBuilder<State, Action>
  private var coreReducer: some ReducerOf<Self> {
    Reduce { state, action in
      switch action {
      case .camera:
        return .none
        
      case .qrCode:
        return .none
      }
    }
  }
}
