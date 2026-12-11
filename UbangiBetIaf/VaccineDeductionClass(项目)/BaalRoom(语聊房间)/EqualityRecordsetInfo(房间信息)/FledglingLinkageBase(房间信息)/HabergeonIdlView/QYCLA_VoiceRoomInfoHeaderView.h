
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomInfoModel.h"
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomInfoHeaderView : UIView

@property(nonatomic, assign) BOOL qyParm_isLive;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomInfoModel *)qyParm_infoModel;

@end

NS_ASSUME_NONNULL_END
