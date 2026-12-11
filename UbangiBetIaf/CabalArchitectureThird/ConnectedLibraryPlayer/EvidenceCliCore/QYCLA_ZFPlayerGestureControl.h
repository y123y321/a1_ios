// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, ZFPlayerGestureType) {
    ZFPlayerGestureTypeUnknown,
    ZFPlayerGestureTypeSingleTap,
    ZFPlayerGestureTypeDoubleTap,
    ZFPlayerGestureTypePan,
    ZFPlayerGestureTypePinch
};

typedef NS_ENUM(NSUInteger, ZFPanDirection) {
    ZFPanDirectionUnknown,
    ZFPanDirectionV,
    ZFPanDirectionH,
};

typedef NS_ENUM(NSUInteger, ZFPanLocation) {
    ZFPanLocationUnknown,
    ZFPanLocationLeft,
    ZFPanLocationRight,
};

typedef NS_ENUM(NSUInteger, ZFPanMovingDirection) {
    ZFPanMovingDirectionUnkown,
    ZFPanMovingDirectionTop,
    ZFPanMovingDirectionLeft,
    ZFPanMovingDirectionBottom,
    ZFPanMovingDirectionRight,
};

typedef NS_OPTIONS(NSUInteger, ZFPlayerDisableGestureTypes) {
    ZFPlayerDisableGestureTypesNone         = 0,
    ZFPlayerDisableGestureTypesSingleTap    = 1 << 0,
    ZFPlayerDisableGestureTypesDoubleTap    = 1 << 1,
    ZFPlayerDisableGestureTypesPan          = 1 << 2,
    ZFPlayerDisableGestureTypesPinch        = 1 << 3,
    ZFPlayerDisableGestureTypesAll          = (ZFPlayerDisableGestureTypesSingleTap | ZFPlayerDisableGestureTypesDoubleTap | ZFPlayerDisableGestureTypesPan | ZFPlayerDisableGestureTypesPinch)
};

typedef NS_OPTIONS(NSUInteger, ZFPlayerDisablePanMovingDirection) {
    ZFPlayerDisablePanMovingDirectionNone         = 0,       
    ZFPlayerDisablePanMovingDirectionVertical     = 1 << 0,  
    ZFPlayerDisablePanMovingDirectionHorizontal   = 1 << 1,  
    ZFPlayerDisablePanMovingDirectionAll          = (ZFPlayerDisablePanMovingDirectionVertical | ZFPlayerDisablePanMovingDirectionHorizontal)  
};

@interface QYCLA_ZFPlayerGestureControl : NSObject

@property (nonatomic, copy, nullable) BOOL(^qyParm_triggerCondition)(QYCLA_ZFPlayerGestureControl *control, ZFPlayerGestureType type, UIGestureRecognizer *gesture, UITouch *touch);

@property (nonatomic, copy, nullable) void(^qyParm_singleTapped)(QYCLA_ZFPlayerGestureControl *control);

@property (nonatomic, copy, nullable) void(^qyParm_doubleTapped)(QYCLA_ZFPlayerGestureControl *control);

@property (nonatomic, copy, nullable) void(^qyParm_beganPan)(QYCLA_ZFPlayerGestureControl *control, ZFPanDirection direction, ZFPanLocation location);

@property (nonatomic, copy, nullable) void(^qyParm_changedPan)(QYCLA_ZFPlayerGestureControl *control, ZFPanDirection direction, ZFPanLocation location, CGPoint velocity);

@property (nonatomic, copy, nullable) void(^qyParm_endedPan)(QYCLA_ZFPlayerGestureControl *control, ZFPanDirection direction, ZFPanLocation location);

@property (nonatomic, copy, nullable) void(^qyParm_pinched)(QYCLA_ZFPlayerGestureControl *control, float scale);

@property (nonatomic, strong, readonly) UITapGestureRecognizer *qyParm_singleTap;

@property (nonatomic, strong, readonly) UITapGestureRecognizer *qyParm_doubleTap;

@property (nonatomic, strong, readonly) UIPanGestureRecognizer *qyParm_panGR;

@property (nonatomic, strong, readonly) UIPinchGestureRecognizer *qyParm_pinchGR;

@property (nonatomic, readonly) ZFPanDirection qyParm_panDirection;

@property (nonatomic, readonly) ZFPanLocation qyParm_panLocation;

@property (nonatomic, readonly) ZFPanMovingDirection qyParm_panMovingDirection;

@property (nonatomic) ZFPlayerDisableGestureTypes qyParm_disableTypes;

@property (nonatomic) ZFPlayerDisablePanMovingDirection qyParm_disablePanMovingDirection;




- (void)addGestureToView:(UIView *)view;




- (void)removeGestureToView:(UIView *)view;

@end

NS_ASSUME_NONNULL_END
