
#import "QYCLA_XZPrivateChatDetailCallWordLayout.h"



@implementation QYCLA_XZPrivateChatDetailCallWordLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;
@synthesize qyParm_statusLayout = _qyParm_statusLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    BOOL qyParm_isSelf = [self.qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];

    NSMutableAttributedString *callImgAttributedString = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:[self GetCallImgType:qyParm_chatModel.callType]] contentMode:UIViewContentModeCenter attachmentSize:CGSizeMake(kScaleWidth(23), kScaleWidth(23)) alignToFont:kGlobelRegularFont(13) alignment:YYTextVerticalAlignmentCenter];
    
    NSMutableAttributedString *qyParm_contentString = [[self getTextType:qyParm_chatModel.callType] qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(14) scale:2].mutableCopy;
    
    qyParm_contentString.yy_font = kGlobelRegularFont(13);
    qyParm_contentString.yy_color = kColor(0xffffff);

    if (!self.qyParm_isSendBySelf && (!qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank || [qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source isEqualToString:@"0"])) {




        qyParm_contentString.yy_color = kColor(0x2b273a);
    }

    if (qyParm_isSelf) {
        [attributed appendAttributedString:qyParm_contentString];
        [attributed yy_appendString:@" "];




        [attributed appendAttributedString:callImgAttributedString];
    } else {
        [attributed appendAttributedString:callImgAttributedString];
        [attributed yy_appendString:@" "];




        [attributed appendAttributedString:qyParm_contentString];
    }
    
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(190), 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    _qyParm_contentTextLayout = attributedLayout;

    
    CGFloat contentLabelX = kScaleWidth(18) + kScaleWidth(10);
    CGFloat contentLabelY =  kScaleWidth(18);
    CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
    CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
    _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    
    CGFloat contentImageViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    CGFloat contentImageViewW = contentLabelW + contentLabelX * 2;
    CGFloat contentImageViewH = contentLabelH + contentLabelY * 2;
    CGFloat contentImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - contentImageViewW + kScaleWidth(10) : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING - kScaleWidth(10);
    _qyParm_bubbleLayout = CGRectMake(contentImageViewX, contentImageViewY, contentImageViewW, contentImageViewH);
    
    CGFloat statusW = STATUS_WIDTH;
    CGFloat statusH = STATUS_HEIGHT;
    CGFloat statusX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(_qyParm_bubbleLayout) - kScaleWidth(10) - statusW : CGRectGetMaxX(_qyParm_bubbleLayout) + kScaleWidth(10);
    CGFloat statusY = CGRectGetMaxY(_qyParm_bubbleLayout) - statusH - kScaleWidth(10);
    _qyParm_statusLayout = CGRectMake(statusX, statusY, statusW, statusH);

    
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_bubbleLayout), CGRectGetMaxY(self.qyParm_avatarImageViewLayout)) + CELL_PADDING;
    
    kLog(@"---word=%f", _cellHeight);
}


- (NSString *)getTextType:(XZPrivateCallType)textType {
    
    BOOL qyParm_isSelf = [self.qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    
    switch (textType) {
        case XZPrivateCallTypeOff_Line:
            return qyParm_isSelf ? @"对方离线" : @"离线未接听";
            break;
        case XZPrivateCallTypeWheat:
            return qyParm_isSelf ? @"对方在麦上" : @"在麦上未接听";
            break;
        case XZPrivateCallTypeHang_up:
            return qyParm_isSelf ? @"已取消语音通话" : @"已取消语音通话";
            break;
        case XZPrivateCallTypeAuton_Hang_up:
            return qyParm_isSelf ? @"对方无应答" : @"已取消语音通话";
            break;
        case XZPrivateCallTypeRefuse:
            return qyParm_isSelf ? @"对方已拒绝" : @"已拒绝语音通话";
            break;
        case XZPrivateCallTypeAnswer_Hang_up:
            return kstrForMat(@"通话时长 ", [QYCLA_YZEGlobalTool ChangeTime:self.qyParm_chatModel.user_chat_duration]);
            break;
        case XZPrivateCallTypeCall_In:
            return qyParm_isSelf ? @"对方忙线中" : @"对方已取消语音通话";
            break;
            
        default:
            break;
    }
}


- (NSString *)GetCallImgType:(XZPrivateCallType)textType {

    BOOL qyParm_isSelf = [self.qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    BOOL qyParm_isHave = self.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank;
    
    switch (textType) {
        case XZPrivateCallTypeOff_Line:
        case XZPrivateCallTypeWheat:
        case XZPrivateCallTypeHang_up:
        case XZPrivateCallTypeAuton_Hang_up:
        case XZPrivateCallTypeRefuse:
            
            if (qyParm_isHave) {
                return @"self_jt";

            } else {
                return qyParm_isSelf ? @"self_jt" : @"oher_jt";

            }
            break;
        case XZPrivateCallTypeCall_In:
        case XZPrivateCallTypeAnswer_Hang_up:
            if (qyParm_isHave) {
                return kHMD("self_jth");

            } else {
                return qyParm_isSelf ? kHMD("self_jth") : kHMD("oher_jth");

            }
            
            break;
        default:
            break;
    }
    return @"";




}

@end
