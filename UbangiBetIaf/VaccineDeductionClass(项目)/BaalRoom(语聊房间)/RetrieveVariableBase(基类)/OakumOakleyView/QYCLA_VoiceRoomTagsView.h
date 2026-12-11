
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseController, QYCLA_VoiceRoomBaseModel;




@interface QYCLA_VoiceRoomTagsView : UIView

+ (instancetype)qyFunc_tagsViewWithCurrentVc:(QYCLA_VoiceRoomBaseController *)qyParm_currentVc;

- (void)qyFunc_setTagsViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
