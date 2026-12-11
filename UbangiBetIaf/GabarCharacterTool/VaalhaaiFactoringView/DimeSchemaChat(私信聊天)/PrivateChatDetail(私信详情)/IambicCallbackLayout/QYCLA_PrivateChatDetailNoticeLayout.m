#define NOTICE_SEND_GIFT_STRING @"点击送礼"
#define NOTICE_FOLLOW_STRING @"点击关注"

#import "QYCLA_PrivateChatDetailNoticeLayout.h"


@implementation QYCLA_PrivateChatDetailNoticeLayout

@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    NSString *content = qyParm_chatModel.content;

    if (!content.isNotBlank) {
        content = [NSString stringWithFormat:@"欢迎使用%@App!",kPRODUCTNAME];
    }
    NSString *whole;
    if (qyParm_chatModel.chatType == HNPrivateChatTypeBeat) {
        NSString *userId = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
        whole = [NSString stringWithFormat:@"%@“拍了拍”%@",[qyParm_chatModel.fromUser.user_id isEqualToString:userId]?@"你":qyParm_chatModel.fromUser.user_nickname,[qyParm_chatModel.toUser.user_id isEqualToString:userId]?@"你":qyParm_chatModel.toUser.user_nickname];
    }else{
         if (qyParm_chatModel.noticeType == HNPrivateChatNoticeSendGift) {
             whole = [NSString stringWithFormat:@"%@ %@", content, NOTICE_SEND_GIFT_STRING];
                
        } else if (qyParm_chatModel.noticeType == HNPrivateChatNoticeFollow) {
            whole = [NSString stringWithFormat:@"%@ %@", content, NOTICE_FOLLOW_STRING];
        } else {
            whole = content;
        }
    }

 
    NSMutableAttributedString *contentAttri = [[NSMutableAttributedString alloc] initWithString:whole];
    contentAttri.yy_font = kGlobelRegularFont(10);
    contentAttri.yy_color = kTitleColor666;
    
    
    if (qyParm_chatModel.noticeType == HNPrivateChatNoticeSendGift) {
        NSRange range = [whole rangeOfString:NOTICE_SEND_GIFT_STRING];
         [contentAttri.string substringWithRange:range];
        
         [contentAttri yy_setColor:kThemeColor2 range:range];
 
        YYTextHighlight *qyParm_highlight = [YYTextHighlight new];
   
        qyParm_highlight.userInfo = @{NOTICE_SEND_GIFT : NOTICE_SEND_GIFT_STRING};
        
        [contentAttri yy_setTextHighlight:qyParm_highlight range:range];
        
    } else if (qyParm_chatModel.noticeType == HNPrivateChatNoticeFollow) {
        
        NSRange range = [whole rangeOfString:NOTICE_FOLLOW_STRING];
        [contentAttri.string substringWithRange:range];
       
        [contentAttri yy_setColor:kThemeColor2 range:range];

       YYTextHighlight *qyParm_highlight = [YYTextHighlight new];
  
       qyParm_highlight.userInfo = @{NOTICE_FOLLOW: NOTICE_FOLLOW_STRING};
       
       [contentAttri yy_setTextHighlight:qyParm_highlight range:range];
        
    }

    CGFloat maxWidth = kScaleWidth(276);
    
    _qyParm_contentTextLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(maxWidth, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:contentAttri];



    CGFloat contentLabelW = _qyParm_contentTextLayout.textBoundingSize.width;
    CGFloat contentLabelH = _qyParm_contentTextLayout.textBoundingSize.height;
    CGFloat contentLabelX = kScaleWidth(7);
    CGFloat contentLabelY = kScaleWidth(3);
    _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    
    CGFloat bubbleW = contentLabelW + contentLabelX * 2;
    CGFloat bubbleH = contentLabelH + contentLabelY * 2;
    CGFloat bubbleX = (kWidth - bubbleW) * 0.5;
    CGFloat bubbleY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    _qyParm_containerViewLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
    
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_containerViewLayout), CGRectGetMaxY(self.qyParm_avatarImageViewLayout)) + CELL_PADDING;
    
}

@end

 








