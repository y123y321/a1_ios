
#import "QYCLA_VoiceRoomMessageCommonLayout.h"
#import "QYCLA_VoiceRoomMessageGiftModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageGiftLayout : QYCLA_VoiceRoomMessageCommonLayout

@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_bubbleLayout;



- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageGiftModel *)model;

@end

NS_ASSUME_NONNULL_END
