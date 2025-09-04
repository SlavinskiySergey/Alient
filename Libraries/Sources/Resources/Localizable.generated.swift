// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
public enum L10n {
  public enum Camera {
    public enum Confirmation {
      /// We don’t know who is the owner. Please, make sure that address is correct and proceed with caution
      public static let subtitle = L10n.tr("Localizable", "camera.confirmation.subtitle", fallback: "We don’t know who is the owner. Please, make sure that address is correct and proceed with caution")
      /// This address is outside of Alien App
      public static let title = L10n.tr("Localizable", "camera.confirmation.title", fallback: "This address is outside of Alien App")
    }
    public enum Mock {
      /// Please simulate the shake gesture to open a popup
      public static let subtitle = L10n.tr("Localizable", "camera.mock.subtitle", fallback: "Please simulate the shake gesture to open a popup")
      /// This is mock camera view
      public static let title = L10n.tr("Localizable", "camera.mock.title", fallback: "This is mock camera view")
    }
  }
  public enum Confirmation {
    public enum Button {
      /// I understand
      public static let accept = L10n.tr("Localizable", "confirmation.button.accept", fallback: "I understand")
      /// Close
      public static let close = L10n.tr("Localizable", "confirmation.button.close", fallback: "Close")
    }
  }
  public enum Main {
    public enum Button {
      /// My Code
      public static let code = L10n.tr("Localizable", "main.button.code", fallback: "My Code")
      /// Scan
      public static let scan = L10n.tr("Localizable", "main.button.scan", fallback: "Scan")
    }
  }
  public enum QrCode {
    public enum Copy {
      public enum Address {
        /// Address copied!
        public static let title = L10n.tr("Localizable", "qrCode.copy.address.title", fallback: "Address copied!")
      }
    }
    public enum Currencies {
      /// Aliencoin, Solana, US Dollar
      public static let title = L10n.tr("Localizable", "qrCode.currencies.title", fallback: "Aliencoin, Solana, US Dollar")
    }
    public enum Description {
      /// To send, use Alien or Solana network only
      public static let subtitle = L10n.tr("Localizable", "qrCode.description.subtitle", fallback: "To send, use Alien or Solana network only")
    }
    public enum Receive {
      /// Receive
      public static let title = L10n.tr("Localizable", "qrCode.receive.title", fallback: "Receive")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension L10n {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = Bundle.fixedModule.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}
