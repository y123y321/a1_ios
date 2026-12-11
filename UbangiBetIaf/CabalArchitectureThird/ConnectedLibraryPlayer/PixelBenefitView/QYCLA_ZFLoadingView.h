// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, ZFLoadingType) {
    ZFLoadingTypeKeep,
    ZFLoadingTypeFadeOut,
};

@interface QYCLA_ZFLoadingView : UIView

@property (nonatomic, assign) ZFLoadingType qyParm_animType;

@property (nonatomic, strong, null_resettable) UIColor *lineColor;

@property (nonatomic) CGFloat lineWidth;

@property (nonatomic) BOOL qyParm_hidesWhenStopped;

@property (nonatomic, readwrite) NSTimeInterval duration;

@property (nonatomic, assign, readonly, getter=isAnimating) BOOL qyParm_animating;




- (void)startAnimating;




- (void)stopAnimating;

@end

NS_ASSUME_NONNULL_END
