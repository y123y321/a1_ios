
#define NOTICE_SEND_GIFT @"NOTICE_SEND_GIFT"
#define NOTICE_FOLLOW @"NOTICE_FOLLOW"

#import "QYCLA_PrivateChatDetailBubbleLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatDetailNoticeLayout : QYCLA_PrivateChatDetailBaseLayout
@property (nonatomic, assign, readonly) CGRect qyParm_containerViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;


@end

NS_ASSUME_NONNULL_END
