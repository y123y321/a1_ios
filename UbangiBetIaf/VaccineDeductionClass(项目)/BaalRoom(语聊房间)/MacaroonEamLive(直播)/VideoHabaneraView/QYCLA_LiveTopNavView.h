
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LiveTopNavView : UIView
@property (nonatomic, weak) UIView *containerView;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_hostImageView;

@property (nonatomic, weak) UIImageView *qyParm_imNetStatusImageView;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;
- (void)qyFunc_updateUI;

- (void)qyFunc_deallocView;


- (void)qyFunc_dSettopHeadView:(NSString *)week_rank_top_avatar;


- (CGRect)qyFunc_getHostSeatFrame ;
@end

NS_ASSUME_NONNULL_END
