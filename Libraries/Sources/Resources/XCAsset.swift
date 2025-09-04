public typealias Colors = XCAsset.Colors
public typealias Images = XCAsset.Images

extension ColorAsset: @unchecked Sendable {}
extension ImageAsset: @unchecked Sendable {}

extension ImageAsset: Equatable {
  public static func == (lhs: ImageAsset, rhs: ImageAsset) -> Bool {
    lhs.name == rhs.name
  }
}
