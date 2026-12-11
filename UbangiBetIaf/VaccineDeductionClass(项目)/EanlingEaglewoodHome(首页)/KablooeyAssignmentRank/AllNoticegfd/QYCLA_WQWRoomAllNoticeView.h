
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel,SWEETAllNoticeModel;
@interface QYCLA_WQWRoomAllNoticeView : UIView
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model;
@end

NS_ASSUME_NONNULL_END
