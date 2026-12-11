// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>

FOUNDATION_EXPORT double ZFPlayerVersionNumber;

FOUNDATION_EXPORT const unsigned char ZFPlayerVersionString[];




#ifndef weakify
#if DEBUG
#if __has_feature(objc_arc)
#define weakify(object) autoreleasepool{} __weak __typeof__(object) weak##_##object = object;
#else
#define weakify(object) autoreleasepool{} __block __typeof__(object) block##_##object = object;
#endif
#else
#if __has_feature(objc_arc)
#define weakify(object) try{} @finally{} {} __weak __typeof__(object) weak##_##object = object;
#else
#define weakify(object) try{} @finally{} {} __block __typeof__(object) block##_##object = object;
#endif
#endif
#endif

#ifndef strongify
#if DEBUG
#if __has_feature(objc_arc)
#define strongify(object) autoreleasepool{} __typeof__(object) object = weak##_##object;
#else
#define strongify(object) autoreleasepool{} __typeof__(object) object = block##_##object;
#endif
#else
#if __has_feature(objc_arc)
#define strongify(object) try{} @finally{} __typeof__(object) object = weak##_##object;
#else
#define strongify(object) try{} @finally{} __typeof__(object) object = block##_##object;
#endif
#endif
#endif

#define ZFPlayerScreenWidth     [[UIScreen mainScreen] bounds].size.width
#define ZFPlayerScreenHeight    [[UIScreen mainScreen] bounds].size.height

#import "QYCLA_ZFPlayerController.h"
#import "QYCLA_ZFPlayerGestureControl.h"
#import "ZFPlayerMediaPlayback.h"
#import "ZFPlayerMediaControl.h"
#import "QYCLA_ZFOrientationObserver.h"
#import "QYCLA_ZFKVOController.h"
#import "UIScrollView+NewTT_ZFPlayer.h"
#import "QYCLA_ZFPlayerLogManager.h"
