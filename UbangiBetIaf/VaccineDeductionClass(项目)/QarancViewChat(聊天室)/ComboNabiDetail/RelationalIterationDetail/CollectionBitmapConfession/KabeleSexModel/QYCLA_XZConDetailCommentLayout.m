
#import "QYCLA_XZConDetailCommentLayout.h"
#define MARGIN_15 kScaleWidth(15)
#define MARGIN_16 kScaleWidth(16)

@implementation QYCLA_XZConDetailCommentLayout


- (void)XZ_layoutWithCommentModel:(QYCLA_ConfessionCommentModel *)qyParm_commentModel {
    self.qyParm_commentModel = qyParm_commentModel;
    
    
    _qyParm_avatarUrl = [NSURL URLWithString:qyParm_commentModel.user_avatar];
    _qyParm_nicknameString = qyParm_commentModel.user_nickname;
    _qyParm_commentString = qyParm_commentModel.love_wal_reply_content;
    
    
    _qyParm_totalReplyString = [NSString stringWithFormat:@"共%@条回复>", qyParm_commentModel.love_wall_reply_number];
    

    _qyParm_rich = [qyParm_commentModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_commentModel.user_charm_level qyFunc_returnCharmLevelImageName];
    
    
    CGFloat avatarImageViewX = MARGIN_15;
    CGFloat avatarImageViewY = kScaleWidth(12);
    CGFloat avatarImageViewW = COMMENT_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = COMMENT_AVATAR_WIDTH_HEIGHT;
    _qyParm_avatarImageViewLayout = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    CGSize nicknameSize = [_qyParm_nicknameString qyFunc_sizeWithFont:kGlobelRegularFont(14)];
    CGFloat nicknameLabelX = CGRectGetMaxX(_qyParm_avatarImageViewLayout) + kScaleWidth(8);
    CGFloat nicknameLabelY = avatarImageViewY;
    CGFloat nicknameLabelW = nicknameSize.width;
    CGFloat nicknameLabelH = kScaleWidth(25);
    _qyParm_nicknameLabelLayout = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
   
  
    CGFloat sexImageViewW = kSEXICONWIDTH;
    CGFloat sexImageViewH = kSEXICONHEIGHT;
    CGFloat sexImageViewX = CGRectGetMaxX(_qyParm_nicknameLabelLayout) + kScaleWidth(6);
    CGFloat sexImageViewY = nicknameLabelY + (nicknameLabelH - sexImageViewH) * 0.5;
    _qyParm_sexImageViewLayout = CGRectMake(sexImageViewX, sexImageViewY, sexImageViewW, sexImageViewH);
    
    
    
    
    
    CGFloat timeLabelX = nicknameLabelX;
    CGFloat timeLabelY = CGRectGetMaxY(_qyParm_nicknameLabelLayout);
    
    _qyParm_userLevelViewLayout = CGRectMake(timeLabelX, timeLabelY, 0, kScaleWidth(25));
    
    
    
    CGFloat commentLabelX = nicknameLabelX;
    CGFloat commentLabelW = kWidth - commentLabelX - MARGIN_15;
    
    
    NSMutableAttributedString *attributed = [_qyParm_commentString qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(14)].mutableCopy;
    attributed.yy_lineSpacing = 5;
    attributed.yy_font = kGlobelRegularFont(14);
    attributed.yy_color = kTitleColor222;
    
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(commentLabelW, 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    _qyParm_commentTextLayout = attributedLayout;

    CGFloat commentLabelY = CGRectGetMaxY(_qyParm_userLevelViewLayout) + kScaleWidth(12);
    CGFloat commentLabelH = attributedLayout.textBoundingSize.height;
    _qyParm_commentLabelLayout = CGRectMake(commentLabelX, commentLabelY, commentLabelW, commentLabelH);
    
    
    CGFloat followButtonY = nicknameLabelY;
    CGFloat followButtonW = kScaleWidth(50) + MARGIN_15;
    CGFloat followButtonH = nicknameLabelH;
    CGFloat followButtonX = kWidth - followButtonW;
    _qyParm_followButtonLayout = CGRectMake(followButtonX, followButtonY, followButtonW, followButtonH);
    



    CGFloat tempHeight = CGRectGetMaxY(_qyParm_commentLabelLayout);
    if ([qyParm_commentModel.love_wall_reply_number integerValue] > 0 && qyParm_commentModel.love_wall_last_reply_content.length > 0) {
        
        CGFloat replyButtonH = 0;
        
        CGFloat replyLabelX = MARGIN_16;
        CGFloat replyLabelW = commentLabelW - replyLabelX * 2;
   
        _qyParm_replyString = [NSString stringWithFormat:@"%@：%@", qyParm_commentModel.last_user_nickname, qyParm_commentModel.love_wall_last_reply_content];
        
        
        NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];
        
        
        NSMutableAttributedString *nicknameAttributed = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@：",qyParm_commentModel.last_user_nickname]];
        nicknameAttributed.yy_font = kGlobelRegularFont(12);
        nicknameAttributed.yy_color = kTitleColor999;
        
        [attributed appendAttributedString:nicknameAttributed];

        
        NSMutableAttributedString *replyAttributed = [qyParm_commentModel.love_wall_last_reply_content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(12)].mutableCopy;
        
        replyAttributed.yy_font = kGlobelRegularFont(12);
        replyAttributed.yy_color = kTitleColor222;
        
        [attributed appendAttributedString:replyAttributed];
        
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(replyLabelW, 9999)];
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
        
        _qyParm_replyTextLayout = attributedLayout;
        
        
        CGFloat replyLabelY = MARGIN_16;
        CGFloat replyLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_replyLabelLayout = CGRectMake(replyLabelX, replyLabelY, replyLabelW, replyLabelH);
        
        replyButtonH = CGRectGetMaxY(_qyParm_replyLabelLayout);
        
        if ([qyParm_commentModel.love_wall_reply_number integerValue] > 1) {
            
            CGSize totalReplySize = [_qyParm_totalReplyString qyFunc_sizeWithFont:kGlobelRegularFont(12)];
            
            CGFloat totalReplyLabelX = MARGIN_16;
            CGFloat totalReplyLabelY = replyButtonH + kScaleWidth(8);
            CGFloat totalReplyLabelW = totalReplySize.width;
            CGFloat totalReplyLabelH = totalReplySize.height;
            _qyParm_totalReplyLabelLayout = CGRectMake(totalReplyLabelX, totalReplyLabelY, totalReplyLabelW, totalReplyLabelH);
            
            replyButtonH = CGRectGetMaxY(_qyParm_totalReplyLabelLayout) + kScaleWidth(8);
            
        } else {
            replyButtonH = replyButtonH + MARGIN_16;
            _qyParm_totalReplyLabelLayout = CGRectZero;
        }
        
        CGFloat replyButtonX = commentLabelX;
        CGFloat replyButtonY = tempHeight + kScaleWidth(8);
        CGFloat replyButtonW = commentLabelW;
        
        _qyParm_replyButtonLayout = CGRectMake(replyButtonX, replyButtonY, replyButtonW, replyButtonH);
        
        tempHeight = CGRectGetMaxY(_qyParm_replyButtonLayout);
        
    } else {
        _qyParm_replyLabelLayout = CGRectZero;
        _qyParm_totalReplyLabelLayout = CGRectZero;
        _qyParm_replyButtonLayout = CGRectZero;
    }
    CGFloat timeLabelW = kScaleWidth(200);
    CGFloat timeLabelH = avatarImageViewH - nicknameLabelH;
    _qyParm_timeLabelLayout = CGRectMake(timeLabelX, tempHeight + kScaleWidth(6), timeLabelW, timeLabelH);
    tempHeight += timeLabelH;
    tempHeight += MARGIN_16;
    
    _cellHeight = tempHeight;
    
}


@end
