
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BattleStepView, QYCLA_VoiceRoomBaseModel;
@protocol YZEBattleStepViewDelegate <NSObject>

- (void)qyFunc_didTouchToStartBattleWithStepView:(QYCLA_BattleStepView *)stepView;

@end

@interface QYCLA_BattleStepView : UIImageView

@property (nonatomic, weak) id<YZEBattleStepViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_updateTime:(NSInteger)time;

@end

NS_ASSUME_NONNULL_END
