
#import <UIKit/UIKit.h>
#import "Config+Const.h"
#import "Config+Const_Swift.h"

UIFont *GlobelFont(CGFloat fontSize) {
    return kGlobelRegularFont(fontSize);
}

UIFont *GlobelRegularFont(CGFloat fontSize) {
    return kGlobelRegularFont(fontSize);
}

UIFont *GlobelSemiboldFont(CGFloat fontSize) {
    return kGlobelSemiboldFont(fontSize);
}

UIFont *GlobelMediumFont(CGFloat fontSize) {
    return kGlobelMediumFont(fontSize);
}

UIFont *GlobelDINABoldFont(CGFloat fontSize) {
    return kGlobelDINABoldFont(fontSize);
}

CGFloat ScaleFont(CGFloat fontSize) {
    return kScaleWidth(fontSize);
}

CGFloat ScaleWidth(CGFloat args) {
    return kScaleWidth(args);
}

UIColor *Color(NSInteger rgbValue) {
    return kColor(rgbValue);
}

UIColor *RGBColor(int rgbValue, CGFloat alpha) {
    return kRGBColor(rgbValue, alpha);
}

// MARK: 变量
NSGenderName const NSGenderNameFemale = @"female";
NSGenderName const NSGenderNameMale = @"male";

CGFloat StatusBarHeight(void) {
    return kStatusBarHeight;
}

CGFloat NavigationBarHeight(void) {
    return kNavigationBarHeight;
}
