// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#define iPhoneX ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? ((NSInteger)(([[UIScreen mainScreen] currentMode].size.height/[[UIScreen mainScreen] currentMode].size.width)*100) == 216) : NO)

#define ZFPlayer_Image(file)                 [QYCLA_ZFUtilities imageNamed:file]

#define ZFPlayer_ScreenWidth                 [[UIScreen mainScreen] bounds].size.width
#define ZFPlayer_ScreenHeight                [[UIScreen mainScreen] bounds].size.height

@interface QYCLA_ZFUtilities : NSObject

+ (NSString *)convertTimeSecond:(NSInteger)timeSecond;

+ (UIImage *)imageWithColor:(UIColor *)color size:(CGSize)size;

+ (UIImage *)imageNamed:(NSString *)name;

@end

