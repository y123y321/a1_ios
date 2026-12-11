
typedef NS_ENUM(NSInteger, YZEWaterWaveAnimateType) {
    YZEWaterWaveAnimateTypeShow,
    YZEWaterWaveAnimateTypeHide,
};

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WaterWaveView : UIView

@property (nonatomic, strong) UIColor *qyParm_firstWaveColor;    
@property (nonatomic, strong) UIColor *qyParm_secondWaveColor;   
@property (nonatomic, assign) CGFloat qyParm_percent;            

-(void) qyFunc_startWave;
-(void) qyFunc_stopWave;
-(void) reset;
- (void)qyFunc_removeFromParentView;

@end

NS_ASSUME_NONNULL_END
