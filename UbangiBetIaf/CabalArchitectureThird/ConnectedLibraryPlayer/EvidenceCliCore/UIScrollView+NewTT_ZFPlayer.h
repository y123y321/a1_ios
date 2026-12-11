// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN




typedef NS_ENUM(NSUInteger, ZFPlayerScrollDirection) {
    ZFPlayerScrollDirectionNone,
    ZFPlayerScrollDirectionUp,         
    ZFPlayerScrollDirectionDown,       
    ZFPlayerScrollDirectionLeft,       
    ZFPlayerScrollDirectionRight       
};




typedef NS_ENUM(NSInteger, ZFPlayerScrollViewDirection) {
    ZFPlayerScrollViewDirectionVertical,
    ZFPlayerScrollViewDirectionHorizontal
};




typedef NS_ENUM(NSInteger, ZFPlayerContainerType) {
    ZFPlayerContainerTypeCell,
    ZFPlayerContainerTypeView
};

@interface UIScrollView (ZFPlayer)

@property (nonatomic, readonly) CGFloat qyParm_zf_lastOffsetY;

@property (nonatomic, readonly) CGFloat qyParm_zf_lastOffsetX;

@property (nonatomic, nullable) NSIndexPath *qyParm_zf_playingIndexPath;

@property (nonatomic, nullable) NSIndexPath *qyParm_zf_shouldPlayIndexPath;

@property (nonatomic, getter=zf_isWWANAutoPlay) BOOL qyParm_zf_WWANAutoPlay;

@property (nonatomic) BOOL qyParm_zf_shouldAutoPlay;

@property (nonatomic) NSInteger qyParm_zf_containerViewTag;

@property (nonatomic) ZFPlayerScrollViewDirection qyParm_zf_scrollViewDirection;

@property (nonatomic, readonly) ZFPlayerScrollDirection qyParm_zf_scrollDirection;

@property (nonatomic, assign) ZFPlayerContainerType qyParm_zf_containerType;

@property (nonatomic, strong) UIView *qyParm_zf_containerView;

@property (nonatomic, assign) BOOL qyParm_zf_stopWhileNotVisible;

@property (nonatomic, assign) BOOL qyParm_zf_stopPlay;

@property (nonatomic, copy, nullable) void(^qyParm_zf_scrollViewDidStopScrollCallback)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_shouldPlayIndexPathCallback)(NSIndexPath *indexPath);

- (void)zf_filterShouldPlayCellWhileScrolled:(void (^ __nullable)(NSIndexPath *indexPath))handler;

- (void)zf_filterShouldPlayCellWhileScrolling:(void (^ __nullable)(NSIndexPath *indexPath))handler;

- (UIView *)zf_getCellForIndexPath:(NSIndexPath *)indexPath;

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void (^ __nullable)(void))completionHandler;

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath animated:(BOOL)animated completionHandler:(void (^ __nullable)(void))completionHandler;

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath animateWithDuration:(NSTimeInterval)duration completionHandler:(void (^ __nullable)(void))completionHandler;


- (void)zf_scrollViewDidEndDecelerating;

- (void)zf_scrollViewDidEndDraggingWillDecelerate:(BOOL)decelerate;

- (void)zf_scrollViewDidScrollToTop;

- (void)zf_scrollViewDidScroll;

- (void)zf_scrollViewWillBeginDragging;



@end

@interface UIScrollView (ZFPlayerCannotCalled)

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerAppearingInScrollView)(NSIndexPath *indexPath, CGFloat qyParm_playerApperaPercent);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDisappearingInScrollView)(NSIndexPath *indexPath, CGFloat qyParm_playerDisapperaPercent);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerWillAppearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDidAppearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerWillDisappearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDidDisappearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic) CGFloat qyParm_zf_playerDisapperaPercent;

@property (nonatomic) CGFloat qyParm_zf_playerApperaPercent;

@property (nonatomic) BOOL qyParm_zf_viewControllerDisappear;

@end

NS_ASSUME_NONNULL_END
