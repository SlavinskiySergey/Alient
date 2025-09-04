import Dependencies
import SwiftUICore

extension DependencyValues {
  public var qrCodeClient: QRCodeClient {
    get { self[QRCodeClient.self] }
    set { self[QRCodeClient.self] = newValue }
  }
}

extension QRCodeClient: TestDependencyKey {
  public static let testValue = Self()
}
