
#define AVATAR_MARGIN  kScaleWidth(15)

#import "QYCLA_PrivateChatDetailBaseLayout.h"

@implementation QYCLA_PrivateChatDetailBaseLayout

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    _qyParm_chatModel = qyParm_chatModel;
    
    CGSize size = [UIScreen mainScreen].bounds.size;

    _qyParm_fromUser = qyParm_chatModel.fromUser;
    
    _qyParm_toUser = qyParm_chatModel.toUser;
    
    _userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    
    _qyParm_avatarUrl = [NSURL URLWithString:_qyParm_fromUser.user_avatar];
    
    
    
    if ([qyParm_chatModel.fromUser.user_id isEqualToString:_userInfo.user_id]) {
        _qyParm_isSendBySelf = YES;
    } else {
        _qyParm_isSendBySelf = NO;
    }
 
    _qyParm_avatarUrl = [NSURL URLWithString:_qyParm_fromUser.user_avatar];
    
 
    if (labs([qyParm_chatModel.lastTime integerValue] - [qyParm_chatModel.time integerValue]) > 5 * 60) {
        CGFloat timeLabelX = 0;
        CGFloat timeLabelY = kScaleWidth(10);
        CGFloat timeLabelW = size.width;
        CGFloat timeLabelH = kScaleWidth(14);
        _qyParm_timeLabelLayout = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    } else {
        _qyParm_timeLabelLayout = CGRectZero;
    }

    
    CGFloat avatarImageViewY = CGRectGetMaxY(_qyParm_timeLabelLayout) + AVATAR_MARGIN;
    CGFloat avatarImageViewW = kScaleWidth(40);
    CGFloat avatarImageViewH = kScaleWidth(40);
    CGFloat avatarImageViewX = _qyParm_isSendBySelf == YES ? size.width - avatarImageViewW - AVATAR_MARGIN : AVATAR_MARGIN;
    _qyParm_avatarImageViewLayout = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    
    
}


@end
