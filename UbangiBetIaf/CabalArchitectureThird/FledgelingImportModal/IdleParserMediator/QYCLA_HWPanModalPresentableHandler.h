
#import <Foundation/Foundation.h>
#import "HWPanModalPresentable.h"
#import "QYCLA_HWPanModalPresentationDelegate.h"

typedef NS_ENUM(NSUInteger, HWPanModalPresentableHandlerMode) {
    HWPanModalPresentableHandlerModeViewController, 
    HWPanModalPresentableHandlerModeView,           
};

NS_ASSUME_NONNULL_BEGIN

@protocol HWPanModalPresentableHandlerDelegate <NSObject>




- (void)adjustPresentableYPos:(CGFloat)yPos;




- (void)presentableTransitionToState:(PresentationState)state;




- (void)dismiss:(BOOL)isInteractive mode:(PanModalInteractiveMode)mode;

@optional
- (void)cancelInteractiveTransition;
- (void)finishInteractiveTransition;

@end

@protocol HWPanModalPresentableHandlerDataSource <NSObject>

- (CGSize)containerSize;
- (BOOL)isBeingDismissed;
- (BOOL)isBeingPresented;
- (BOOL)isFormPositionAnimating;

@optional
- (BOOL)isPresentedViewAnchored;
- (BOOL)isPresentedControllerInteractive;

@end

@interface QYCLA_HWPanModalPresentableHandler : NSObject <UIGestureRecognizerDelegate>

@property (nonatomic, assign, readonly) CGFloat qyParm_shortFormYPosition;
@property (nonatomic, assign, readonly) CGFloat qyParm_longFormYPosition;
@property (nonatomic, assign, readonly) BOOL qyParm_extendsPanScrolling;
@property (nonatomic, assign, readonly) BOOL qyParm_anchorModalToLongForm;
@property (nonatomic, assign, readonly) CGFloat qyParm_anchoredYPosition;

@property (nonatomic, strong, readonly) UIPanGestureRecognizer *panGestureRecognizer;
@property (nonatomic, strong, readonly) UIPanGestureRecognizer *qyParm_screenEdgeGestureRecognizer;

@property (nonatomic, assign) HWPanModalPresentableHandlerMode mode;
@property (nonatomic, weak) UIView<HWPanModalIndicatorProtocol> *qyParm_dragIndicatorView;
@property (nonatomic, weak) UIView *qyParm_presentedView;  

@property(nonatomic, weak) id <HWPanModalPresentableHandlerDelegate> delegate;
@property(nonatomic, weak) id <HWPanModalPresentableHandlerDataSource> dataSource;

- (instancetype)initWithPresentable:(id <HWPanModalPresentable>)qyParm_presentable;
+ (instancetype)handlerWithPresentable:(id <HWPanModalPresentable>)qyParm_presentable;

+ (instancetype)new NS_UNAVAILABLE;
- (instancetype)init NS_UNAVAILABLE;

- (void)observeScrollable;

- (void)configureScrollViewInsets;

- (void)setScrollableContentOffset:(CGPoint)offset animated:(BOOL)animated;

- (void)configureViewLayout;

@end

NS_ASSUME_NONNULL_END
