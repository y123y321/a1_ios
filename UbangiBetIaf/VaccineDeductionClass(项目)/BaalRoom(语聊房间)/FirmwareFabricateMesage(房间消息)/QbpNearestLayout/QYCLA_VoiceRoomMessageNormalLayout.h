
#define CONTENT_FONT  kGlobelMediumFont(12)

#import "QYCLA_VoiceRoomMessageCommonLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageNormalLayout : QYCLA_VoiceRoomMessageCommonLayout

@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model;

@end

NS_ASSUME_NONNULL_END
