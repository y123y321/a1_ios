
#ifndef Config_Const_Swift_h
#define Config_Const_Swift_h

#import <UIKit/UIKit.h>
#import "Config+Const.h"

NS_ASSUME_NONNULL_BEGIN

// MARK: UI部分
UIFont *GlobelFont(CGFloat fontSize);

UIFont *GlobelRegularFont(CGFloat fontSize);

UIFont *GlobelSemiboldFont(CGFloat fontSize);

UIFont *GlobelMediumFont(CGFloat fontSize);

UIFont *GlobelDINABoldFont(CGFloat fontSize);

CGFloat ScaleFont(CGFloat fontSize);
CGFloat ScaleWidth(CGFloat args);
UIColor *Color(NSInteger rgbValue);

UIColor *RGBColor(int rgbValue, CGFloat alpha);

// MARK: 变量
typedef NSString *NSGenderName NS_TYPED_EXTENSIBLE_ENUM;
extern NSGenderName const NSGenderNameFemale;   // 女
extern NSGenderName const NSGenderNameMale;   // 男

CGFloat StatusBarHeight(void);
CGFloat NavigationBarHeight(void);

NS_ASSUME_NONNULL_END

#endif /* Config_Const_Swift_h */
