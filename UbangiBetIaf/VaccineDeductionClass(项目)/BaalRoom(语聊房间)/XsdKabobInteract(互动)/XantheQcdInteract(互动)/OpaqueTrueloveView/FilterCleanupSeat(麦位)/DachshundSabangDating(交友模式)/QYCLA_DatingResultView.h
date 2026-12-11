
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomSeatContainerView, QYCLA_VoiceRoomBaseModel;
@interface QYCLA_DatingResultView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomSeatContainerView *qyParm_seatView;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

- (void)qyFunc_setViewDataWithDic:(NSDictionary *)dic;

@end

NS_ASSUME_NONNULL_END
