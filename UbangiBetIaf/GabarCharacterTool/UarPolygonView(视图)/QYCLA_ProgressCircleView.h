
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ProgressCircleView : UIView
@property (nonatomic, assign) BOOL needShowCenterLabel;




@property (strong, nonatomic)UIColor *centerColor;




@property (strong, nonatomic)UIColor *qyParm_arcBackColor;




@property (strong, nonatomic)UIColor *qyParm_arcFinishColor;




@property (strong, nonatomic)UIColor *qyParm_arcUnfinishColor;




@property (strong, nonatomic)UIColor *qyParm_baseColor;




@property (nonatomic,assign)BOOL qyParm_isStartDisplay;




@property (assign, nonatomic)float qyParm_percent;




@property (assign, nonatomic)NSTimeInterval second;




@property (assign, nonatomic)NSTimeInterval qyParm_totalSecond;




@property (assign, nonatomic)float width;




@property (assign, nonatomic)CGLineCap lineCapStyle;

- (void)qyFunc_pause;

- (void)qyFunc_continue;

@end

NS_ASSUME_NONNULL_END
