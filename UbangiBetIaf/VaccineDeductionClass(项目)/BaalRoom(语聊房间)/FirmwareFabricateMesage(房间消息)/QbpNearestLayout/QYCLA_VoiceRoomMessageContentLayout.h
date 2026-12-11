#define CONTENT_FONT  kGlobelMediumFont(12)
#import "QYCLA_VoiceRoomMessageCommonLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageContentLayout : QYCLA_VoiceRoomMessageCommonLayout


@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_bubbleLayout;


- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model;


- (void)qyFunc_layoutWithModel2:(QYCLA_VoiceRoomMessageCommonModel *)model;


@end

NS_ASSUME_NONNULL_END

 








