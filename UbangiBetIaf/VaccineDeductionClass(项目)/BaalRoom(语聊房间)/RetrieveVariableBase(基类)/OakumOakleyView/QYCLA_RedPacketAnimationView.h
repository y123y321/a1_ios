
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RedPacketAnimationView : UIView

@property (nonatomic, copy) NSString *qyParm_rand_reward_id;
@property (nonatomic, copy) NSString *room_id;

- (void)qyFunc_setEndDuration:(NSInteger)endDuration;

- (void)qyFunc_hideView;

@end

NS_ASSUME_NONNULL_END
