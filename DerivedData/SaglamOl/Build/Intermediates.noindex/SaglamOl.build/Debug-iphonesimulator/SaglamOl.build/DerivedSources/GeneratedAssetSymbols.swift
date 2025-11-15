import Foundation
#if canImport(AppKit)
import AppKit
#endif
#if canImport(UIKit)
import UIKit
#endif
#if canImport(SwiftUI)
import SwiftUI
#endif
#if canImport(DeveloperToolsSupport)
import DeveloperToolsSupport
#endif

#if SWIFT_PACKAGE
private let resourceBundle = Foundation.Bundle.module
#else
private class ResourceBundleClass {}
private let resourceBundle = Foundation.Bundle(for: ResourceBundleClass.self)
#endif

// MARK: - Color Symbols -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension DeveloperToolsSupport.ColorResource {

    /// The "background_color" asset catalog color resource.
    static let background = DeveloperToolsSupport.ColorResource(name: "background_color", bundle: resourceBundle)

    /// The "background_color_signup" asset catalog color resource.
    static let backgroundColorSignup = DeveloperToolsSupport.ColorResource(name: "background_color_signup", bundle: resourceBundle)

    /// The "background_color_textField" asset catalog color resource.
    static let backgroundColorTextField = DeveloperToolsSupport.ColorResource(name: "background_color_textField", bundle: resourceBundle)

    /// The "textField_color" asset catalog color resource.
    static let textField = DeveloperToolsSupport.ColorResource(name: "textField_color", bundle: resourceBundle)

}

// MARK: - Image Symbols -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension DeveloperToolsSupport.ImageResource {

    /// The "Apple" asset catalog image resource.
    static let apple = DeveloperToolsSupport.ImageResource(name: "Apple", bundle: resourceBundle)

    /// The "Google" asset catalog image resource.
    static let google = DeveloperToolsSupport.ImageResource(name: "Google", bundle: resourceBundle)

    /// The "Paypal" asset catalog image resource.
    static let paypal = DeveloperToolsSupport.ImageResource(name: "Paypal", bundle: resourceBundle)

    /// The "doctor_icon" asset catalog image resource.
    static let doctorIcon = DeveloperToolsSupport.ImageResource(name: "doctor_icon", bundle: resourceBundle)

    /// The "facebook_icon" asset catalog image resource.
    static let facebookIcon = DeveloperToolsSupport.ImageResource(name: "facebook_icon", bundle: resourceBundle)

    /// The "favorite_icon" asset catalog image resource.
    static let favoriteIcon = DeveloperToolsSupport.ImageResource(name: "favorite_icon", bundle: resourceBundle)

    /// The "filter_icon" asset catalog image resource.
    static let filterIcon = DeveloperToolsSupport.ImageResource(name: "filter_icon", bundle: resourceBundle)

    /// The "google_icon" asset catalog image resource.
    static let googleIcon = DeveloperToolsSupport.ImageResource(name: "google_icon", bundle: resourceBundle)

    /// The "hiddenEye" asset catalog image resource.
    static let hiddenEye = DeveloperToolsSupport.ImageResource(name: "hiddenEye", bundle: resourceBundle)

    /// The "launchScreen" asset catalog image resource.
    static let launchScreen = DeveloperToolsSupport.ImageResource(name: "launchScreen", bundle: resourceBundle)

    /// The "notification_icon" asset catalog image resource.
    static let notificationIcon = DeveloperToolsSupport.ImageResource(name: "notification_icon", bundle: resourceBundle)

    /// The "register_icon" asset catalog image resource.
    static let registerIcon = DeveloperToolsSupport.ImageResource(name: "register_icon", bundle: resourceBundle)

    /// The "search_icon" asset catalog image resource.
    static let searchIcon = DeveloperToolsSupport.ImageResource(name: "search_icon", bundle: resourceBundle)

    /// The "setting_icon" asset catalog image resource.
    static let settingIcon = DeveloperToolsSupport.ImageResource(name: "setting_icon", bundle: resourceBundle)

}

// MARK: - Color Symbol Extensions -

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSColor {

    /// The "background_color" asset catalog color.
    static var background: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .background)
#else
        .init()
#endif
    }

    /// The "background_color_signup" asset catalog color.
    static var backgroundColorSignup: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .backgroundColorSignup)
#else
        .init()
#endif
    }

    /// The "background_color_textField" asset catalog color.
    static var backgroundColorTextField: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .backgroundColorTextField)
#else
        .init()
#endif
    }

    /// The "textField_color" asset catalog color.
    static var textField: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .textField)
#else
        .init()
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIColor {

    /// The "background_color" asset catalog color.
    static var background: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .background)
#else
        .init()
#endif
    }

    /// The "background_color_signup" asset catalog color.
    static var backgroundColorSignup: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .backgroundColorSignup)
#else
        .init()
#endif
    }

    /// The "background_color_textField" asset catalog color.
    static var backgroundColorTextField: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .backgroundColorTextField)
#else
        .init()
#endif
    }

    /// The "textField_color" asset catalog color.
    static var textField: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .textField)
#else
        .init()
#endif
    }

}
#endif

#if canImport(SwiftUI)
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.Color {

    /// The "background_color" asset catalog color.
    static var background: SwiftUI.Color { .init(.background) }

    /// The "background_color_signup" asset catalog color.
    static var backgroundColorSignup: SwiftUI.Color { .init(.backgroundColorSignup) }

    /// The "background_color_textField" asset catalog color.
    static var backgroundColorTextField: SwiftUI.Color { .init(.backgroundColorTextField) }

    /// The "textField_color" asset catalog color.
    static var textField: SwiftUI.Color { .init(.textField) }

}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.ShapeStyle where Self == SwiftUI.Color {

    /// The "background_color" asset catalog color.
    static var background: SwiftUI.Color { .init(.background) }

    /// The "background_color_signup" asset catalog color.
    static var backgroundColorSignup: SwiftUI.Color { .init(.backgroundColorSignup) }

    /// The "background_color_textField" asset catalog color.
    static var backgroundColorTextField: SwiftUI.Color { .init(.backgroundColorTextField) }

    /// The "textField_color" asset catalog color.
    static var textField: SwiftUI.Color { .init(.textField) }

}
#endif

// MARK: - Image Symbol Extensions -

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSImage {

    /// The "Apple" asset catalog image.
    static var apple: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .apple)
#else
        .init()
#endif
    }

    /// The "Google" asset catalog image.
    static var google: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .google)
#else
        .init()
#endif
    }

    /// The "Paypal" asset catalog image.
    static var paypal: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .paypal)
#else
        .init()
#endif
    }

    /// The "doctor_icon" asset catalog image.
    static var doctorIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .doctorIcon)
#else
        .init()
#endif
    }

    /// The "facebook_icon" asset catalog image.
    static var facebookIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .facebookIcon)
#else
        .init()
#endif
    }

    /// The "favorite_icon" asset catalog image.
    static var favoriteIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .favoriteIcon)
#else
        .init()
#endif
    }

    /// The "filter_icon" asset catalog image.
    static var filterIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .filterIcon)
#else
        .init()
#endif
    }

    /// The "google_icon" asset catalog image.
    static var googleIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .googleIcon)
#else
        .init()
#endif
    }

    /// The "hiddenEye" asset catalog image.
    static var hiddenEye: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .hiddenEye)
#else
        .init()
#endif
    }

    /// The "launchScreen" asset catalog image.
    static var launchScreen: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .launchScreen)
#else
        .init()
#endif
    }

    /// The "notification_icon" asset catalog image.
    static var notificationIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .notificationIcon)
#else
        .init()
#endif
    }

    /// The "register_icon" asset catalog image.
    static var registerIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .registerIcon)
#else
        .init()
#endif
    }

    /// The "search_icon" asset catalog image.
    static var searchIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .searchIcon)
#else
        .init()
#endif
    }

    /// The "setting_icon" asset catalog image.
    static var settingIcon: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .settingIcon)
#else
        .init()
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIImage {

    /// The "Apple" asset catalog image.
    static var apple: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .apple)
#else
        .init()
#endif
    }

    /// The "Google" asset catalog image.
    static var google: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .google)
#else
        .init()
#endif
    }

    /// The "Paypal" asset catalog image.
    static var paypal: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .paypal)
#else
        .init()
#endif
    }

    /// The "doctor_icon" asset catalog image.
    static var doctorIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .doctorIcon)
#else
        .init()
#endif
    }

    /// The "facebook_icon" asset catalog image.
    static var facebookIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .facebookIcon)
#else
        .init()
#endif
    }

    /// The "favorite_icon" asset catalog image.
    static var favoriteIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .favoriteIcon)
#else
        .init()
#endif
    }

    /// The "filter_icon" asset catalog image.
    static var filterIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .filterIcon)
#else
        .init()
#endif
    }

    /// The "google_icon" asset catalog image.
    static var googleIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .googleIcon)
#else
        .init()
#endif
    }

    /// The "hiddenEye" asset catalog image.
    static var hiddenEye: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .hiddenEye)
#else
        .init()
#endif
    }

    /// The "launchScreen" asset catalog image.
    static var launchScreen: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .launchScreen)
#else
        .init()
#endif
    }

    /// The "notification_icon" asset catalog image.
    static var notificationIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .notificationIcon)
#else
        .init()
#endif
    }

    /// The "register_icon" asset catalog image.
    static var registerIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .registerIcon)
#else
        .init()
#endif
    }

    /// The "search_icon" asset catalog image.
    static var searchIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .searchIcon)
#else
        .init()
#endif
    }

    /// The "setting_icon" asset catalog image.
    static var settingIcon: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .settingIcon)
#else
        .init()
#endif
    }

}
#endif

// MARK: - Thinnable Asset Support -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@available(watchOS, unavailable)
extension DeveloperToolsSupport.ColorResource {

    private init?(thinnableName: Swift.String, bundle: Foundation.Bundle) {
#if canImport(AppKit) && os(macOS)
        if AppKit.NSColor(named: NSColor.Name(thinnableName), bundle: bundle) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#elseif canImport(UIKit) && !os(watchOS)
        if UIKit.UIColor(named: thinnableName, in: bundle, compatibleWith: nil) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSColor {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
#if !targetEnvironment(macCatalyst)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIColor {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
#if !os(watchOS)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(SwiftUI)
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.Color {

    private init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
        if let resource = thinnableResource {
            self.init(resource)
        } else {
            return nil
        }
    }

}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.ShapeStyle where Self == SwiftUI.Color {

    private init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
        if let resource = thinnableResource {
            self.init(resource)
        } else {
            return nil
        }
    }

}
#endif

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@available(watchOS, unavailable)
extension DeveloperToolsSupport.ImageResource {

    private init?(thinnableName: Swift.String, bundle: Foundation.Bundle) {
#if canImport(AppKit) && os(macOS)
        if bundle.image(forResource: NSImage.Name(thinnableName)) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#elseif canImport(UIKit) && !os(watchOS)
        if UIKit.UIImage(named: thinnableName, in: bundle, compatibleWith: nil) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSImage {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ImageResource?) {
#if !targetEnvironment(macCatalyst)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIImage {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ImageResource?) {
#if !os(watchOS)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

