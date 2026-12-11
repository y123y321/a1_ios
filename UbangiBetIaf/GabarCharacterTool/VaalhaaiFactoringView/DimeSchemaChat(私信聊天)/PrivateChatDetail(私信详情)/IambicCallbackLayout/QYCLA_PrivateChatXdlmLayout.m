//
//  QYCLA_PrivateChatXdlmLayout.m
//  QYPUCT
//
//  Created by wqw on 2022/3/29.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatXdlmLayout.h"


@implementation QYCLA_PrivateChatXdlmLayout

@synthesize qyParm_statusLayout = _qyParm_statusLayout;
@synthesize cellHeight = _cellHeight;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    
    
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *callImgAttributedString = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"self_jth"] contentMode:UIViewContentModeCenter attachmentSize:CGSizeMake(kScaleWidth(23), kScaleWidth(23)) alignToFont:kGlobelRegularFont(14) alignment:YYTextVerticalAlignmentCenter];
    
    NSMutableAttributedString *qyParm_contentString = [qyParm_chatModel.content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(14) scale:2].mutableCopy;
    

    if (!self.qyParm_isSendBySelf && (!qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank || [qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source isEqualToString:@"0"])) {
        qyParm_contentString.yy_color = kColor(0x2b273a);
    }

    if (self.qyParm_isSendBySelf) {
        [attributed appendAttributedString:qyParm_contentString];
        [attributed yy_appendString:@" "];
        [attributed appendAttributedString:callImgAttributedString];
    } else {
        [attributed appendAttributedString:callImgAttributedString];
        [attributed yy_appendString:@" "];
        [attributed appendAttributedString:qyParm_contentString];
    }
    attributed.yy_font = kGlobelRegularFont(14);
    attributed.yy_color = kWhiteColor;
    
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

//    UIColor *color1 ;
//    UIColor *color11;
//    if ([qyParm_chatModel.order_type isEqualToString:@"normal"]) {
//        color1 = kColor(self.qyParm_isSendBySelf?0xFFB8C7:0xFE8CAF);
//        color11 = !self.qyParm_isSendBySelf?kColor(0xFFB8C7):kColor(0xFE8CAF);
//    }else{
//        color1 = kColor(self.qyParm_isSendBySelf?0x766BFF:0xD86AFF);
//        color11 = !self.qyParm_isSendBySelf?kColor(0x766BFF):kColor(0xD86AFF);
//    }
    
    CGFloat cor = 20;
    _qyParm_bubbleImage = [UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(self.qyParm_isSendBySelf?cor:0, self.qyParm_isSendBySelf?0:cor, cor, cor);
        corner.fillColor = [qyParm_chatModel.order_type isEqualToString:@"normal"]?kColor(0xFF9EB9):kColor(0x836BFF);
    } size:_qyParm_bubbleLayout.size];

    
//    _qyParm_bubbleImage = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//        graColor.fromColor = color1;
//        graColor.toColor = color11;
//        graColor.type = QQGradualChangeTypeLeftToRight;
//    } size:_qyParm_bubbleLayout.size cornerRadius:QQRadiusMake(self.qyParm_isSendBySelf?cor:0, self.qyParm_isSendBySelf?0:cor, cor, cor)];
    
}


@end
