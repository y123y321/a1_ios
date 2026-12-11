//
//  AppConst.h
//  Saving
//
//  Created by Cat King之王 on 9/15/20.
//  Copyright © 2020 tudu. All rights reserved.
//

#ifndef AppConst_h
#define AppConst_h


#define kWidth ([UIScreen mainScreen].bounds.size.width)
#define kHeight ([UIScreen mainScreen].bounds.size.height)

#define kScaleWidth(__VA_ARGS__)  ([UIScreen mainScreen].bounds.size.width/375)*(__VA_ARGS__)

#define kWeakObj(type)  __weak typeof(type) weak##type = type;
#define kStrongObj(type)  __strong typeof(type) type = weak##type;

#define kWeakSelf __weak typeof(self) weakSelf = self;

#define kWindow  [UIApplication sharedApplication].keyWindow

#define kCornerViewBorderRadius(View, Radius, Width, BorderColor)\
[View.layer setCornerRadius:(Radius)];\
[View.layer setMasksToBounds:YES];\
[View.layer setBorderWidth:(Width)];\
[View.layer setBorderColor:[BorderColor CGColor]]


#define SendMessage(name,dic) [[NSNotificationCenter defaultCenter] postNotificationName:name object:nil userInfo:dic];

#define kAdd_Observer(_notificationName, _observer, _observerSelector, _obj) [[NSNotificationCenter defaultCenter] addObserver:_observer selector:@selector(_observerSelector) name:_notificationName object: _obj];

#define kRemove_Observer(_observer) [[NSNotificationCenter defaultCenter] removeObserver: _observer];


#define kGlobelRegularFont(__VA_ARGS__)  ([UIFont fontWithName:@"PingFangSC-Regular" size:kScaleWidth(__VA_ARGS__)])

#define kGlobelMediumFont(__VA_ARGS__)  ([UIFont fontWithName:@"PingFangSC-Medium" size:kScaleWidth(__VA_ARGS__)])

#define kGlobelSemiboldFont(__VA_ARGS__)  ([UIFont fontWithName:@"PingFangSC-Semibold" size:kScaleWidth(__VA_ARGS__)])

#define kHelveticaFont(__VA_ARGS__)  ([UIFont fontWithName:@"Helvetica" size:kScaleWidth(__VA_ARGS__)])

#define kImpactFont(__VA_ARGS__)  ([UIFont fontWithName:@"Impact" size:kScaleWidth(__VA_ARGS__)])

#define kGlobelDINABoldFont(__VA_ARGS__) ([UIFont fontWithName:@"DINAlternate-Bold" size:kScaleWidth(__VA_ARGS__)])

#define YZENavigationBarTitleFont kGlobelMediumFont(17)

#define YZENavigationBarTranslucentTitleColor  kColor(0xffffff)

#define kRegularF14 kGlobelRegularFont(14)

#define kIMAGEMake(img) [UIImage imageNamed:img]


#define kIsiPhoneX \
({BOOL kIsiPhoneX = NO;\
if (@available(iOS 11.0, *)) {\
kIsiPhoneX = [[UIApplication sharedApplication] delegate].window.safeAreaInsets.bottom > 0.0;\
}\
(kIsiPhoneX);})

#define kStatusBarHeight [QYCLA_YZEGlobalTool qyFunc_getStatusBarHeight]

#define kNavigationBarHeight (kStatusBarHeight + kNoStatusNavigationBarHeight)

#define kNoStatusNavigationBarHeight (44)

#define kTabbarHeight (kIsiPhoneX ? 83 : 49)
#define kSafeAreaBottomHeight (kIsiPhoneX ? 34 : 0)

//#define kSafeAreaTopHeight (kIsiPhoneX ? 44.f : 20)

#define TTMinHeight(__VA_ARGS__)  MIN(__VA_ARGS__,kHeight-kNavigationBarHeight - kMargin16*2)

//当前App版本号
#define APP_Version [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"]
/** 获取APP build版本 */
#define APP_BUILD ([[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleVersion"])


#ifdef DEBUG
#define kLog(...) printf("%s\n",[[NSString stringWithFormat:__VA_ARGS__]UTF8String]);
#else
#define kLog(...)
#endif



#define kCoinName [QYCLA_UserDefaults qyFunc_getConfigModel].coin_name
#define kCoinNameTechnician [QYCLA_UserDefaults qyFunc_getConfigModel].technician_coin_name
#define kDotName [QYCLA_UserDefaults qyFunc_getConfigModel].dot_name


#define kPlaceImage  [UIImage imageWithColor:[QYCLA_YZEGlobalTool qyFunc_randomPlaceholderColor]]

#define kPlaceUserImage kIMAGEMake(kHMD("user_placeholder"))

#define kUserImage kIMAGEMake(@"user_placeholder")

#define kListImage kIMAGEMake(@"live_main_list_null")

#define kListNullImage kIMAGEMake(kHMD("live_main_list_null"))

#define kLitCoinImage kIMAGEMake(kHMD("coin_icon"))

#define kUIColorFromHexAlpha(hex, a) [UIColor colorWithRed:((float)((hex & 0xFF0000) >> 16))/255.0 green:((float)((hex & 0xFF00) >> 8))/255.0 blue:((float)(hex & 0xFF))/255.0 alpha:(a)]

#define kColor(rgbValue) [UIColor colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 green:((float)((rgbValue & 0xFF00) >> 8))/255.0 blue:((float)(rgbValue & 0xFF))/255.0 alpha:1.0]

#define kRGBColor(rgbValue, a) [UIColor colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 green:((float)((rgbValue & 0xFF00) >> 8))/255.0 blue:((float)(rgbValue & 0xFF))/255.0 alpha:a]

#define kRandomColor  [UIColor colorWithRed:(arc4random_uniform(256))/255.0 green:(arc4random_uniform(256))/255.0 blue:(arc4random_uniform(256))/255.0 alpha:1]

#define kUIGetColor(r, g, b) [UIColor colorWithRed:(r)/255.0 green:(g)/255.0 blue:(b)/255.0 alpha:1]

#define kTitleColor222 kColor(0x181818)
#define kTitleColor666 kColor(0x5d5b64)
#define kTitleColor999 kColor(0xacacab)

#define kWhiteColor [UIColor whiteColor]
#define kRed3Color kColor(0xFF5959)

#define kRed2Color kColor(0xFF3737)
#define kRedColor kColor(0xFF6B64)
#define kPinkColor kColor(0xFF71B4)

#define kRed2Color kColor(0xFF3737)

#define kGreenColor kColor(0x29EB80)
#define kYellowColor kColor(0xFFFF00)
#define kYellow2Color kColor(0xFFCB61)
#define kBlueColor kColor(0x00FFEB)
#define kBlue2Color kColor(0x82ECFF)


#define kYellowColor2 kColor(0xFFD63E)

#define kBrownColor kColor(0x964A00)

#define kBrownColor1 kColor(0xFAE0A9)

#define kCannotBtnColor kThemeAlphaColor(0.5)
#define kCannotBtnColor2 kColor(0xCCCBD0)

#define kBackgroundColor kColor(0xF6F8FA)
#define kLineColor  kColor(0xf4f5fa)
#define kLineAlphaColor(a)  kRGBColor(0xf4f5fa, a)

#define kThemeOldColor kColor(0x7230ee)

#define kThemeColor kColor(0x669BFF)
#define kThemeAlphaColor(a)  kRGBColor(0xFFB85C, a)


#define kThemeColor2 kColor(0x68E8FF)
#define kThemeColor3 kColor(0x658EFF)


#define YZERootViewController  [UIApplication sharedApplication].delegate.window.rootViewController


#define YZEVERSION  ([[QYCLA_UserDefaults qyFunc_getConfigModel].version.app_version_code  integerValue] > [APP_BUILD integerValue])

#define YZEISEXAMIN  [[QYCLA_UserDefaults qyFunc_getConfigModel].examine_flg isEqualToString:@"Y"]
#define kMargin15   kScaleWidth(15)
#define kMargin16   kScaleWidth(16)

#define kMargin20   kScaleWidth(20)

#define kLEVELICONWIDTH   kScaleWidth(29)
#define kLEVELICONHEIGHT   kScaleWidth(14)

#define kSEXICONWIDTH      kScaleWidth(14)
#define kSEXICONHEIGHT     kScaleWidth(14)
#define kSEXANDAGEPADDING  kScaleWidth(4)
#define kSEXANDAGEMARGIN kScaleWidth(7)

#define kNEWUSERICONWIDTH      kScaleWidth(29)
#define kNEWUSERICONHEIGHT     kScaleWidth(14)

#define kUSERROLEICONWIDTH      kScaleWidth(34)
#define kUSERROLEICONHEIGHT     kScaleWidth(15)

#define kNUMBERICONWIDTH      kScaleWidth(17)
#define kNUMBERICONHEIGHT     kScaleWidth(17)

#define kKnighthoodICONWIDTH      kScaleWidth(25)
#define kKnighthoodICONHEIGHT     kScaleWidth(20)

#define kONLINEWIDTH  kScaleWidth(46)
#define kONLINEHEIGHT kScaleWidth(14)

#define kHUATI kScaleWidth(12)

#define kDRAWGIFTWIDTH  kScaleWidth(35)
#define kDRAWGIFTSPACE  kScaleWidth(36)


#define kISTechnician [[QYCLA_UserDefaults qyFunc_getUserModel].technician_show_flg isEqualToString:@"N"]







#define YYCodingImplementation \
- (id)initWithCoder:(NSCoder *)decoder \
{ \
if (self = [super init]) { \
[self yy_modelInitWithCoder:decoder]; \
} \
return self; \
} \
\
- (void)encodeWithCoder:(NSCoder *)encoder \
{ \
[self yy_modelEncodeWithCoder:encoder]; \
}


#define singtonInterface  + (instancetype)shareInstance;


#define singtonImplement(class) \
\
static class *_shareInstance; \
\
+ (instancetype)shareInstance { \
\
if(_shareInstance == nil) {\
_shareInstance = [[class alloc] init]; \
} \
return _shareInstance; \
} \




#undef lgf_GetXibView
#define lgf_GetXibView(className, bundleStr) [lgf_Bundle(bundleStr) loadNibNamed:NSStringFromClass([className class]) owner:self options:nil].firstObject;

#undef lgf_Bundle
#define lgf_Bundle(bundleName)\
[NSBundle bundleWithPath:[[NSBundle bundleForClass:[self class]] pathForResource:bundleName ofType:@"bundle"]] ?: [NSBundle mainBundle]

#undef lgf_BundlePath
#define lgf_BundlePath(pathName)\
[[NSBundle bundleWithPath:[[NSBundle mainBundle] bundlePath]] pathForResource:pathName ofType:nil]

#undef lgf_XibViewForH
#define lgf_XibViewForH + (instancetype)lgf
#undef lgf_XibViewForM
#define lgf_XibViewForM(className, bundleStr) \
+ (instancetype)lgf\
{\
return lgf_GetXibView(className, bundleStr);\
}


#define kstrForMat(stringOne,stringTwo) [NSString stringWithFormat:@"%@%@",stringOne,stringTwo]
#define kPWCoin @"陪玩币"


#define kMyUserDefult [NSUserDefaults standardUserDefaults]


/**
 字典回调

 @param pDic 回调字典
 */
typedef void(^BlockPDic)(NSDictionary *pDic);
typedef void(^BlockPArr)(NSArray *pArr);
typedef void(^BlockPMutArr)(NSMutableArray *pArr);
typedef void(^BlockPString)(NSString *pStr);
typedef void(^BlockPInt)(NSInteger pInt);
typedef void(^BlockPFloat)(float pFloat);
typedef void(^BlockPDouble)(double pDouble);
typedef void(^BlockPBOOL)(BOOL pBOOL);

typedef void(^BlockPVoid)(void);



#endif /* AppConst_h */
