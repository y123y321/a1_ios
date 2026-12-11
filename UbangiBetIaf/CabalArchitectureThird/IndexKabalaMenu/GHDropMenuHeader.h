//  gitHub:https://github.com/shabake/GHDropMenuDemo

#ifndef GHDropMenuHeader_h
#define GHDropMenuHeader_h
#define weakself(self)  __weak __typeof(self) weakSelf = self

#define kGHScreenWidth  [UIScreen mainScreen].bounds.size.width
#define kGHScreenHeight [UIScreen mainScreen].bounds.size.height

#define iPhoneXRAndXSMAX (kGHScreenWidth == 414.f && kGHScreenHeight == 896.f ? YES : NO)
#define iPhoneXAndXS (kGHScreenWidth == 375.f && kGHScreenHeight == 812.f ? YES : NO)
#define kGHSafeAreaBottomHeight ((iPhoneXAndXS || iPhoneXRAndXSMAX) ?34 : 0)
#define kGHSafeAreaTopHeight ((iPhoneXAndXS || iPhoneXRAndXSMAX) ? 88.f : 64.f)
#define kStatusBarHeight ((iPhoneXAndXS || iPhoneXRAndXSMAX)  ? 44.f : 20.f)
#define kNavBarHeight 44.f
#define kTabBarHeight  (iPhoneX ? (49.f+34.f) : 49.f)

#define kKeyWindow [UIApplication sharedApplication].keyWindow

#define kWidthRete   kWidth / 375.0 
#define kHeightRete  kWidth / 667.0 
#define kAutoWithSize(r) r*kWidth / 375.0
#define kFont(size) kAutoWithSize(size)

#define kAutoHeightSize(r) r*kHeight / 667.0

#define kFilterButtonHeight 44
#define kFilterButtonWidth 44

#import "UIView+NewTT_Extension.h"
#import "NSArray+NewTT_Bounds.h"
#endif 

