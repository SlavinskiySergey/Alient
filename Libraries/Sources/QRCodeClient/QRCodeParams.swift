import CoreGraphics

public struct QRCodeParams {
  let content: String
  let width: CGFloat
  let contentColor: CGColor
  let backgroundColor: CGColor
  let icon: CGImage?
  
  public init(
    content: String,
    width: CGFloat,
    contentColor: CGColor,
    backgroundColor: CGColor,
    icon: CGImage? = nil
  ) {
    self.content = content
    self.width = width
    self.contentColor = contentColor
    self.backgroundColor = backgroundColor
    self.icon = icon
  }
}
