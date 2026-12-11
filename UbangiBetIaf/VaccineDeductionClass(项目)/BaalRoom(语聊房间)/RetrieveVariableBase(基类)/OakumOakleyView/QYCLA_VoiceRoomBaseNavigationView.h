
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomBaseNavigationView : UIView
@property (nonatomic, weak) UIImageView *qyParm_imNetStatusImageView;


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_deallocView;

@end

NS_ASSUME_NONNULL_END
