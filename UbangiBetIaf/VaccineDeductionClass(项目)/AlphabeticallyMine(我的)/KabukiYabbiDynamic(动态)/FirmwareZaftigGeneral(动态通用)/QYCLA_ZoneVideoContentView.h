
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class HNZoneModel;
@interface QYCLA_ZoneVideoContentView : UIImageView

@property (nonatomic, copy) void (^qyParm_touchVideoHandler)(void);


- (void)qyFunc_setVideoContentViewDataWithModel:(HNZoneModel *)qyParm_zoneModel;

@end

NS_ASSUME_NONNULL_END
