
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomWaitQueueView : UIView

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel withOrder:(BOOL)qyParm_isOrder;

@end

NS_ASSUME_NONNULL_END
