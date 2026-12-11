
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomMessageChatLayout.h"
#import "QYCLA_VoiceRoomBaseModel.h"

typedef void(^RedBagDetailOpenBlock)(QYCLA_VoiceRoomMessageChatLayout * _Nullable layout,YZERoomRedBagState state,NSString *fall_msg);

typedef void(^RedBagDetailOpenSuccessBlock)(YZEVoiceRoomBaseRedEnvelopeDetailModel * _Nullable model);

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_VoiceRoomRedBagDetailView : UIView


@property (nonatomic, strong) UIImageView *qyParm_bgImgView;

- (void)setModel:(QYCLA_VoiceRoomMessageChatLayout *)layout withBlock:(RedBagDetailOpenBlock)block;

- (void)setTimeModel:(YZEVoiceRoomBaseRedEnvelopeModel *)model withBlock:(RedBagDetailOpenSuccessBlock)block;

- (void)qyFunc_dellocView;

@end

NS_ASSUME_NONNULL_END
