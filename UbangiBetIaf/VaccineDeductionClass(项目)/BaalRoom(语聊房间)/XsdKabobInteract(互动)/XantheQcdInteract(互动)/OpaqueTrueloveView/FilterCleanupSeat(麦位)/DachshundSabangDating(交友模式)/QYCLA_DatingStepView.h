
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_DatingStepView, QYCLA_VoiceRoomBaseModel;
@protocol YZEDatingStepViewDelegate <NSObject>

- (void)qyFunc_didTouchToChooseCoupleWithStepView:(QYCLA_DatingStepView *)stepView;

- (void)qyFunc_didTouchToShowResultWithStepView:(QYCLA_DatingStepView *)stepView;

- (void)qyFunc_didTouchToRestartWithStepView:(QYCLA_DatingStepView *)stepView;

@end

@interface QYCLA_DatingStepView : UIImageView
@property (nonatomic, weak) id<YZEDatingStepViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_updateChooseCoupleTime:(NSInteger)time;
@end

NS_ASSUME_NONNULL_END
