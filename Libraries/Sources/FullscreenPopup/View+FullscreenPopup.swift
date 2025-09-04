import PopupView
import Resources
import SwiftUI

extension View {
  public func fullscreenPopup<Content: View>(
    isPresented: Binding<Bool>,
    @ViewBuilder contentView: @escaping () -> Content
  ) -> some View {
    self.popup(
      isPresented: isPresented,
      view: contentView,
      customize: {
        $0
        .type(.floater())
        .position(.bottom)
        .animation(.spring())
        .backgroundColor(Colors.bgPrimary.swiftUIColor)
        .closeOnTap(false)
      }
    )
  }
}
