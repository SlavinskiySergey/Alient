import ComposableArchitecture

@Reducer
public struct CameraReducer {
  public enum Action: BindableAction {
    case binding(BindingAction<State>)
    case onClosePopupTapped
    case onConfirmTapped
    case onShake
  }

  @ObservableState
  public struct State: Equatable {
    var showConfirmationPopup: Bool = false
    
    public init() {}
  }

  public init() {}

  public var body: some ReducerOf<Self> {
    BindingReducer()
    coreReducer
  }

  @ReducerBuilder<State, Action>
  private var coreReducer: some ReducerOf<Self> {
    Reduce { state, action in
      switch action {
      case .binding:
        return .none
        
      case .onClosePopupTapped,
          .onConfirmTapped:
        state.showConfirmationPopup = false
        return .none
        
      case .onShake:
        if !state.showConfirmationPopup {
          state.showConfirmationPopup = true
        }
        return .none
      }
    }
  }
}
