
#define TEXT_PADDING  kScaleWidth(10)
#define ARROW_WIDTH  kScaleWidth(4)

#import "QYCLA_PrivateChatDetailWordLayout.h"


@implementation QYCLA_PrivateChatDetailWordLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;
@synthesize qyParm_statusLayout = _qyParm_statusLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    


    NSMutableAttributedString *attributed = [qyParm_chatModel.content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(14) scale:2].mutableCopy;
    
    attributed.yy_font = kGlobelRegularFont(13);
    attributed.yy_color = kColor(0xffffff);

    if (!self.qyParm_isSendBySelf && (!qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank || [qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source isEqualToString:@"0"])) {




        attributed.yy_color = kColor(0x2b273a);
    }

    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(190), 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    _qyParm_contentTextLayout = attributedLayout;

    
    CGFloat contentLabelX = kScaleWidth(18) + kScaleWidth(10);
    CGFloat contentLabelY = kScaleWidth(12) + kScaleWidth(10);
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

    if ([qyParm_chatModel.user_chat_forbid_flg isEqualToString:@"Y"] || qyParm_chatModel.timStatus == Msg_Status_UFail) {

        _cellHeight += kScaleWidth(8);
    }
    
    
    kLog(@"---word=%f", _cellHeight);
}

@end
