//
//  QYCLA_PrivateChatRedLayout.m
//  QYPUCT
//
//  Created by xgy on 31/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatRedLayout.h"

@implementation QYCLA_PrivateChatRedLayout

@synthesize cellHeight = _cellHeight;


- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    
    _qyParm_giftString = qyParm_chatModel.repacket_content;
    _qyParm_expString = qyParm_chatModel.repacket_coin;

    
    CGFloat giftImageViewW = kScaleWidth(26);
    CGFloat giftViewH = kScaleWidth(60);
    CGFloat giftLabelH = kScaleWidth(16);
    CGFloat expLabelH = kScaleWidth(15);
    CGFloat margin = kScaleWidth(7);

    
    CGFloat giftLabelX = self.qyParm_isSendBySelf == YES ? kScaleWidth(12) : margin+giftImageViewW+margin;
    CGFloat giftLabelY = (giftViewH - (giftLabelH + expLabelH + margin)) * 0.5;
   
    
     CGFloat giftLabelW = MIN([_qyParm_giftString qyFunc_sizeWithFont:kGlobelRegularFont(13)].width, kScaleWidth(200));
//    CGFloat giftLabelW2 = [_qyParm_expString qyFunc_sizeWithFont:kGlobelRegularFont(13)].width + 40;

    
    
    _qyParm_giftLabelLayout = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
   
    CGFloat expLabelW = MIN([_qyParm_expString qyFunc_sizeWithFont:kGlobelRegularFont(13)].width + 70,kScaleWidth(200));
    CGFloat expLabelX = giftLabelX;
    CGFloat expLabelY = CGRectGetMaxY(_qyParm_giftLabelLayout) + margin;
    
    _qyParm_expLabelLayout = CGRectMake(expLabelX, expLabelY, expLabelW, expLabelH);
    

    
    CGFloat giftViewW = MAX(MAX(expLabelW, giftLabelW), kScaleWidth(110)) + giftImageViewW + margin + margin + margin + margin;
   
    
    CGFloat giftViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - giftViewW + kScaleWidth(10-10): CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING  - kScaleWidth(10-10);
    
    
    CGFloat giftViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    _qyParm_redpViewLayout = CGRectMake(giftViewX, giftViewY, giftViewW, giftViewH);

    
    
    CGFloat giftImageViewH = kScaleWidth(35);
    CGFloat giftImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetWidth(_qyParm_redpViewLayout) - giftImageViewW - margin :  margin;
    CGFloat giftImageViewY = (giftViewH - giftImageViewH)/2;
    _qyParm_giftImageViewLayout = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
    


    _cellHeight = MAX(CGRectGetMaxY(_qyParm_redpViewLayout), CGRectGetMaxY(_qyParm_giftImageViewLayout)) + CELL_PADDING;
    
    kLog(@"---gift=%f", _cellHeight);
}


@end
