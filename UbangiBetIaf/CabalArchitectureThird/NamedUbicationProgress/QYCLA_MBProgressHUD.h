


#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreGraphics/CoreGraphics.h>

@protocol MBProgressHUDDelegate;


typedef enum {
	


	MBProgressHUDModeIndeterminate,
	


	MBProgressHUDModeDeterminate,
	


	MBProgressHUDModeDeterminateHorizontalBar,
	


	MBProgressHUDModeAnnularDeterminate,
	


	MBProgressHUDModeCustomView,
	


	MBProgressHUDModeText
} MBProgressHUDMode;

typedef enum {
	


	MBProgressHUDAnimationFade,
	


	MBProgressHUDAnimationZoom,
	MBProgressHUDAnimationZoomOut = MBProgressHUDAnimationZoom,
	MBProgressHUDAnimationZoomIn
} MBProgressHUDAnimation;


#ifndef MB_INSTANCETYPE
#if __has_feature(objc_instancetype)
	#define MB_INSTANCETYPE instancetype
#else
	#define MB_INSTANCETYPE id
#endif
#endif

#ifndef MB_STRONG
#if __has_feature(objc_arc)
	#define MB_STRONG strong
#else
	#define MB_STRONG retain
#endif
#endif

#ifndef MB_WEAK
#if __has_feature(objc_arc_weak)
	#define MB_WEAK weak
#elif __has_feature(objc_arc)
	#define MB_WEAK unsafe_unretained
#else
	#define MB_WEAK assign
#endif
#endif

#if NS_BLOCKS_AVAILABLE
typedef void (^MBProgressHUDCompletionBlock)();
#endif





@interface QYCLA_MBProgressHUD : UIView




+ (MB_INSTANCETYPE)showHUDAddedTo:(UIView *)view animated:(BOOL)animated;




+ (BOOL)qyParm_hideHUDForView:(UIView *)view animated:(BOOL)animated;




+ (NSUInteger)qyParm_hideAllHUDsForView:(UIView *)view animated:(BOOL)animated;




+ (MB_INSTANCETYPE)HUDForView:(UIView *)view;




+ (NSArray *)qyParm_allHUDsForView:(UIView *)view;




- (id)initWithWindow:(UIWindow *)window;




- (id)initWithView:(UIView *)view;




- (void)show:(BOOL)animated;




- (void)hide:(BOOL)animated;




- (void)hide:(BOOL)animated afterDelay:(NSTimeInterval)delay;




- (void)showWhileExecuting:(SEL)method onTarget:(id)target withObject:(id)object animated:(BOOL)animated;

#if NS_BLOCKS_AVAILABLE




- (void)showAnimated:(BOOL)animated whileExecutingBlock:(dispatch_block_t)block;




- (void)showAnimated:(BOOL)animated whileExecutingBlock:(dispatch_block_t)block completionBlock:(MBProgressHUDCompletionBlock)completion;




- (void)showAnimated:(BOOL)animated whileExecutingBlock:(dispatch_block_t)block onQueue:(dispatch_queue_t)queue;




- (void)showAnimated:(BOOL)animated whileExecutingBlock:(dispatch_block_t)block onQueue:(dispatch_queue_t)queue
		  completionBlock:(MBProgressHUDCompletionBlock)completion;




@property (copy) MBProgressHUDCompletionBlock completionBlock;

#endif




@property (assign) MBProgressHUDMode mode;




@property (assign) MBProgressHUDAnimation qyParm_animationType;




@property (MB_STRONG) UIView *customView;




@property (MB_WEAK) id<MBProgressHUDDelegate> delegate;




@property (copy) NSString *labelText;




@property (copy) NSString *qyParm_detailsLabelText;




@property (assign) float opacity;




@property (MB_STRONG) UIColor *color;




@property (assign) float qyParm_xOffset;




@property (assign) float qyParm_yOffset;




@property (assign) float margin;




@property (assign) BOOL qyParm_dimBackground;




@property (assign) float qyParm_graceTime;




@property (assign) float minShowTime;




@property (assign) BOOL qyParm_taskInProgress;




@property (assign) BOOL qyParm_removeFromSuperViewOnHide;




@property (MB_STRONG) UIFont* qyParm_labelFont;




@property (MB_STRONG) UIFont* qyParm_detailsLabelFont;




@property (assign) float progress;




@property (assign) CGSize minSize;




@property (assign, getter = isSquare) BOOL qyParm_square;

@end


@protocol MBProgressHUDDelegate <NSObject>

@optional




- (void)qyParm_hudWasHidden:(QYCLA_MBProgressHUD *)hud;

@end





@interface MBRoundProgressView : UIView 




@property (nonatomic, assign) float progress;




@property (nonatomic, MB_STRONG) UIColor *progressTintColor;




@property (nonatomic, MB_STRONG) UIColor *backgroundTintColor;




@property (nonatomic, assign, getter = isAnnular) BOOL qyParm_annular;

@end





@interface MBBarProgressView : UIView




@property (nonatomic, assign) float progress;




@property (nonatomic, MB_STRONG) UIColor *lineColor;




@property (nonatomic, MB_STRONG) UIColor *qyParm_progressRemainingColor;




@property (nonatomic, MB_STRONG) UIColor *qyParm_progressColor;

@end
