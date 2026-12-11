//  QYCLA_FHHFPSIndicator:https://github.com/jvjishou/QYCLA_FHHFPSIndicator

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "UIWindow+NewTT_FHH.h"


typedef enum {
    FPSIndicatorPositionTopLeft,        
    FPSIndicatorPositionTopRight,       
    FPSIndicatorPositionBottomCenter    
} FPSIndicatorPosition;


@interface QYCLA_FHHFPSIndicator : NSObject

@property(nonatomic,assign) FPSIndicatorPosition qyParm_fpsLabelPosition;





+ (QYCLA_FHHFPSIndicator *)sharedFPSIndicator;






- (void)fpsLabelColor:(UIColor *)color;




- (void)show;




- (void)hide;

@end
