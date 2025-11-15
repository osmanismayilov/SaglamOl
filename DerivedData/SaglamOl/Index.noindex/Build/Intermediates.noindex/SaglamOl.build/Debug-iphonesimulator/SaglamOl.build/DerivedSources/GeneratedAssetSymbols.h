#import <Foundation/Foundation.h>

#if __has_attribute(swift_private)
#define AC_SWIFT_PRIVATE __attribute__((swift_private))
#else
#define AC_SWIFT_PRIVATE
#endif

/// The resource bundle ID.
static NSString * const ACBundleID AC_SWIFT_PRIVATE = @"DevOS.SaglamOl";

/// The "background_color" asset catalog color resource.
static NSString * const ACColorNameBackgroundColor AC_SWIFT_PRIVATE = @"background_color";

/// The "background_color_signup" asset catalog color resource.
static NSString * const ACColorNameBackgroundColorSignup AC_SWIFT_PRIVATE = @"background_color_signup";

/// The "background_color_textField" asset catalog color resource.
static NSString * const ACColorNameBackgroundColorTextField AC_SWIFT_PRIVATE = @"background_color_textField";

/// The "textField_color" asset catalog color resource.
static NSString * const ACColorNameTextFieldColor AC_SWIFT_PRIVATE = @"textField_color";

/// The "Apple" asset catalog image resource.
static NSString * const ACImageNameApple AC_SWIFT_PRIVATE = @"Apple";

/// The "Google" asset catalog image resource.
static NSString * const ACImageNameGoogle AC_SWIFT_PRIVATE = @"Google";

/// The "Paypal" asset catalog image resource.
static NSString * const ACImageNamePaypal AC_SWIFT_PRIVATE = @"Paypal";

/// The "doctor_icon" asset catalog image resource.
static NSString * const ACImageNameDoctorIcon AC_SWIFT_PRIVATE = @"doctor_icon";

/// The "facebook_icon" asset catalog image resource.
static NSString * const ACImageNameFacebookIcon AC_SWIFT_PRIVATE = @"facebook_icon";

/// The "favorite_icon" asset catalog image resource.
static NSString * const ACImageNameFavoriteIcon AC_SWIFT_PRIVATE = @"favorite_icon";

/// The "filter_icon" asset catalog image resource.
static NSString * const ACImageNameFilterIcon AC_SWIFT_PRIVATE = @"filter_icon";

/// The "google_icon" asset catalog image resource.
static NSString * const ACImageNameGoogleIcon AC_SWIFT_PRIVATE = @"google_icon";

/// The "hiddenEye" asset catalog image resource.
static NSString * const ACImageNameHiddenEye AC_SWIFT_PRIVATE = @"hiddenEye";

/// The "launchScreen" asset catalog image resource.
static NSString * const ACImageNameLaunchScreen AC_SWIFT_PRIVATE = @"launchScreen";

/// The "notification_icon" asset catalog image resource.
static NSString * const ACImageNameNotificationIcon AC_SWIFT_PRIVATE = @"notification_icon";

/// The "register_icon" asset catalog image resource.
static NSString * const ACImageNameRegisterIcon AC_SWIFT_PRIVATE = @"register_icon";

/// The "search_icon" asset catalog image resource.
static NSString * const ACImageNameSearchIcon AC_SWIFT_PRIVATE = @"search_icon";

/// The "setting_icon" asset catalog image resource.
static NSString * const ACImageNameSettingIcon AC_SWIFT_PRIVATE = @"setting_icon";

#undef AC_SWIFT_PRIVATE
