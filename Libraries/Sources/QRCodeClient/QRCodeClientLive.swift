import Dependencies
import EFQRCode
import SwiftUICore

extension QRCodeClient: DependencyKey {
  public static let liveValue = {
    return Self(
      generate: { params in
        let icon: EFStyleParamIcon? = params.icon.map {
          EFStyleParamIcon(
            image: .static(image: $0),
            borderColor: params.backgroundColor,
            percentage: 0.3
          )
        }
        let generator = try EFQRCode.Generator(
          params.content,
          style: .basic(
            params: .init(
              icon: icon,
              backdrop: .init(color: params.backgroundColor),
              position: .init(
                style: .roundedRectangle,
                size: 0.5,
                color: params.contentColor
              ),
              data: .init(
                style: .round,
                scale: 0.75,
                color: params.contentColor
              ),
              align: .init(
                style: .round,
                size: 0.75,
                color: params.contentColor
              ),
              timing: .init(style: .round)
            )
          )
        )
        let image = try generator.toImage(width: params.width)
        return Image(uiImage: image)
      }
    )
  }()
}
