
#import "QYCLA_PrivateChatDetailGiftLayout.h"

@implementation QYCLA_PrivateChatDetailGiftLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    if (self.qyParm_isSendBySelf == YES) {
     
        _qyParm_giftString = [NSString stringWithFormat:@"送出%@个%@",qyParm_chatModel.gift.giftNum, qyParm_chatModel.gift.giftName];
        _qyParm_expString = [NSString stringWithFormat:@"+财富值%@", qyParm_chatModel.gift.richAddNum];
    } else {
       
        _qyParm_giftString = [NSString stringWithFormat:@"收到%@个%@",qyParm_chatModel.gift.giftNum, qyParm_chatModel.gift.giftName];
        _qyParm_expString = [NSString stringWithFormat:@"+魅力值%@", qyParm_chatModel.gift.charmAddNum];
    }
    
     CGFloat giftViewH = kScaleWidth(75);
    
    CGFloat giftLabelH = kScaleWidth(15);
    CGFloat expLabelH = kScaleWidth(13);
    CGFloat margin = kScaleWidth(7);

    CGFloat giftLabelX = self.qyParm_isSendBySelf == YES ? kScaleWidth(68) : kScaleWidth(23);
    CGFloat giftLabelY = (giftViewH - (giftLabelH + expLabelH + margin)) * 0.5;
   
    
     CGFloat giftLabelW = [_qyParm_giftString qyFunc_sizeWithFont:kGlobelRegularFont(13)].width;
    
    
    
    _qyParm_giftLabelLayout = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
   
    CGFloat expLabelW = [_qyParm_expString qyFunc_sizeWithFont:kGlobelRegularFont(11)].width;
    
    CGFloat giftViewW = MAX(expLabelW, giftLabelW) + kScaleWidth(90);
   
    
    CGFloat giftViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - giftViewW + kScaleWidth(10): CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING  - kScaleWidth(10);
    
    
    
    CGFloat giftViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    _qyParm_giftViewLayout = CGRectMake(giftViewX, giftViewY, giftViewW, giftViewH);
    _qyParm_bubbleLayout = _qyParm_giftViewLayout;

    CGFloat expLabelX = giftLabelX;
    CGFloat expLabelY = CGRectGetMaxY(_qyParm_giftLabelLayout) + margin;
    
    _qyParm_expLabelLayout = CGRectMake(expLabelX, expLabelY, expLabelW, expLabelH);
    
    
    CGFloat giftImageViewW = kScaleWidth(41);
    CGFloat giftImageViewH = kScaleWidth(41);
    CGFloat giftImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(_qyParm_giftViewLayout) + kScaleWidth(19) : CGRectGetMaxX(_qyParm_giftViewLayout) - giftImageViewW - kScaleWidth(19);
    CGFloat giftImageViewY = giftViewY + (giftViewH - giftImageViewH) * 0.5;
    _qyParm_giftImageViewLayout = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
    


    _cellHeight = MAX(CGRectGetMaxY(_qyParm_giftViewLayout), CGRectGetMaxY(_qyParm_giftImageViewLayout)) + CELL_PADDING;
    
    kLog(@"---gift=%f", _cellHeight);
}

@end
