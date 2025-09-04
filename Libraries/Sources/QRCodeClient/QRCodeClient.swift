import DependenciesMacros
import SwiftUICore

@DependencyClient
public struct QRCodeClient: Sendable {
  public var generate: @Sendable (QRCodeParams) throws -> Image
}
