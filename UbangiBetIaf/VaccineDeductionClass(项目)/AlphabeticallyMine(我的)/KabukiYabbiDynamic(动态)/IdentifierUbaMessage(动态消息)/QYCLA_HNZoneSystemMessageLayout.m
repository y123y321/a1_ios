#define MARGIN  kScaleWidth(16)
#define REPLY_MARGIN  kScaleWidth(8)
#import "QYCLA_HNZoneSystemMessageLayout.h"

@implementation QYCLA_HNZoneSystemMessageLayout

- (void)qyFunc_layoutWithModel:(HNZoneSystemMessageModel *)messageModel {
    self.messageModel = messageModel;
    

    _qyParm_nicknameString = messageModel.send_user_nickname;
    _qyParm_ageString = messageModel.send_user_age;
    
    _qyParm_rich = messageModel.send_rich_level;
    _qyParm_charm = messageModel.send_charm_level;
    
    HNZoneMessageExtraModel *extraModel = messageModel.message_target_extra;
    
    if ([messageModel.message_type isEqualToString:kHMD("gift")]) {

        _qyParm_contentString = [NSString stringWithFormat:@"给你打赏了%@个%@",extraModel.gift_num, extraModel.gift_name];
        _qyParm_replyNicknameString = extraModel.user_nickname;
    } else if ([messageModel.message_type isEqualToString:kHMD("comment")]) {

        _qyParm_contentString = messageModel.message_content;
        _qyParm_replyNicknameString = extraModel.user_nickname;
    } else {
        _qyParm_contentString = messageModel.message_content;
    }
    
    
    _qyParm_replyString = extraModel.extra_content;
    
    
    CGFloat avatarImageViewX = MARGIN;
    CGFloat avatarImageViewY = MARGIN;
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT;
    _qyParm_avatarImageViewLayout = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    
   
    CGSize nicknameSize = [_qyParm_nicknameString qyFunc_sizeWithFont:kGlobelRegularFont(14)];
    
    CGFloat nicknameLabelX = CGRectGetMaxX(_qyParm_avatarImageViewLayout) + kScaleWidth(5);
    CGFloat nicknameLabelY = avatarImageViewY;
    CGFloat nicknameLabelW = nicknameSize.width;
    CGFloat nicknameLabelH = kScaleWidth(25);
    _qyParm_nicknameLabelLayout = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    CGFloat sexImageViewW = kSEXICONWIDTH;
   CGFloat sexImageViewH = kSEXICONHEIGHT;
   CGFloat sexImageViewX = CGRectGetMaxX(_qyParm_nicknameLabelLayout) + kScaleWidth(6);
   CGFloat sexImageViewY = nicknameLabelY + (nicknameLabelH - sexImageViewH) * 0.5;
   _qyParm_sexImageViewLayout = CGRectMake(sexImageViewX, sexImageViewY, sexImageViewW, sexImageViewH);


    
    CGFloat richX = CGRectGetMinX(self.qyParm_nicknameLabelLayout);
    CGFloat richY = CGRectGetMaxY(self.qyParm_nicknameLabelLayout);
    
    _qyParm_levelLayout = CGRectMake(richX, richY, kScaleWidth(300), kScaleWidth(25));


    CGFloat timeLabelX = nicknameLabelX;
    CGFloat timeLabelY = CGRectGetMaxY(_qyParm_levelLayout);
    

    CGFloat timeLabelW = kScaleWidth(180);
    CGFloat timeLabelH = avatarImageViewH - nicknameLabelH;
    _qyParm_timeLabelLayout = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    if ([messageModel.message_type isEqualToString:kHMD("gift")]) {

        _qyParm_replyButtonLayout = CGRectZero;
        
        CGSize checkSize = [@"查看详情 >" qyFunc_sizeWithFont:kGlobelRegularFont(10)];
        
        CGFloat checkDetailLabelW = checkSize.width;
        CGFloat checkDetailLabelH = checkSize.height;
        CGFloat checkDetailLabelX = kWidth - checkDetailLabelW - MARGIN;
        CGFloat checkDetailLabelY = avatarImageViewY;
        _qyParm_checkDetailLabelLayout = CGRectMake(checkDetailLabelX, checkDetailLabelY, checkDetailLabelW, checkDetailLabelH);
    } else {
        _qyParm_checkDetailLabelLayout = CGRectZero;
        
        CGFloat replyButtonW = kScaleWidth(55);
        CGFloat replyButtonH = kScaleWidth(28);
        CGFloat replyButtonX = kWidth - replyButtonW - MARGIN;
        CGFloat replyButtonY = avatarImageViewY;
        _qyParm_replyButtonLayout = CGRectMake(replyButtonX, replyButtonY, replyButtonW, replyButtonH);
    }
    
    
    CGFloat tempHeight = CGRectGetMaxY(_qyParm_timeLabelLayout) + kScaleWidth(8);
    
    if (_qyParm_contentString.length > 0) {
        
        NSMutableAttributedString *attributed = [_qyParm_contentString qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(12)].mutableCopy;
        
        
        attributed.yy_font = kGlobelRegularFont(12);
        attributed.yy_color = kTitleColor222;
        
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kWidth - MARGIN * 2 - richX, 9999)];
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
        
        _qyParm_contentTextLayout = attributedLayout;
        
        CGFloat contentLabelX = richX;
        CGFloat contentLabelY = tempHeight;
        CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
        CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
        
        tempHeight = CGRectGetMaxY(_qyParm_contentLabelLayout) + kScaleWidth(8);
        
    }
    
    if (_qyParm_replyString.length > 0) {
        CGFloat replyViewX = richX;
        CGFloat replyViewY = tempHeight;
        CGFloat replyViewW = kWidth - MARGIN * 2 - richX;
        
        CGFloat replyTempleHeight = 0;
        
        if ([messageModel.message_type isEqualToString:kHMD("gift")] || [messageModel.message_type isEqualToString:kHMD("comment")]) {

            
            CGFloat replyAvatarImageViewX = REPLY_MARGIN;
            CGFloat replyAvatarImageViewY = REPLY_MARGIN;
            CGFloat replyAvatarImageViewW = REPLY_AVATAR_WIDTH_HEIGHT;
            CGFloat replyAvatarImageViewH = REPLY_AVATAR_WIDTH_HEIGHT;
            _qyParm_replyAvatarImageViewLayout = CGRectMake(replyAvatarImageViewX, replyAvatarImageViewY, replyAvatarImageViewW, replyAvatarImageViewH);
            
            CGSize nicknameSize = [_qyParm_replyNicknameString qyFunc_sizeWithFont:kGlobelRegularFont(12)];
            
            CGFloat nicknameLabelX = CGRectGetMaxX(_qyParm_replyAvatarImageViewLayout) + kScaleWidth(5);
            CGFloat nicknameLabelY = replyAvatarImageViewY ;
            CGFloat nicknameLabelW = nicknameSize.width;
            CGFloat nicknameLabelH = replyAvatarImageViewH;
            _qyParm_replyNicknameLabelLayout = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
            
            
            CGFloat replyTimeW = kScaleWidth(180);
            CGFloat replyTimeX = replyViewW - replyTimeW - REPLY_MARGIN;
            CGFloat replyTimeY = replyAvatarImageViewY;
            CGFloat replyTimeH = replyAvatarImageViewH;
            _qyParm_replyTimeLayout = CGRectMake(replyTimeX, replyTimeY, replyTimeW, replyTimeH);
            
            
            replyTempleHeight = CGRectGetMaxY(_qyParm_replyAvatarImageViewLayout) + REPLY_MARGIN;
            
        } else {
            
            CGFloat replyTimeW = kScaleWidth(180);
            CGFloat replyTimeX = replyViewW - replyTimeW - REPLY_MARGIN;
            CGFloat replyTimeY = REPLY_MARGIN;
            CGFloat replyTimeH = kScaleWidth(12);
            _qyParm_replyTimeLayout = CGRectMake(replyTimeX, replyTimeY, replyTimeW, replyTimeH);
            
            replyTempleHeight = CGRectGetMaxY(_qyParm_replyTimeLayout) + REPLY_MARGIN;
            
        }
        
        if ([_messageModel.message_type isEqualToString:kHMD("love_wall_like")] || [_messageModel.message_type isEqualToString:kHMD("love_wall_comment")]) {

            _qyParm_replyString = kstrForMat(@"表白墙：", _qyParm_replyString);
        }
        
        NSMutableAttributedString *attributed = [_qyParm_replyString qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(12)].mutableCopy;
        
        
        attributed.yy_font = kGlobelRegularFont(12);
        attributed.yy_color = kTitleColor222;
        
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(replyViewW - REPLY_MARGIN * 2, 9999)];
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
        
        _qyParm_replyTextLayout = attributedLayout;
        
        CGFloat replyLabelX = REPLY_MARGIN;
        CGFloat replyLabelY = replyTempleHeight;
        CGFloat replyLabelW = attributedLayout.textBoundingSize.width;
        CGFloat replyLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_replyLabelLayout = CGRectMake(replyLabelX, replyLabelY, replyLabelW, replyLabelH);
        
        
        CGFloat replyViewH = CGRectGetMaxY(_qyParm_replyLabelLayout) + REPLY_MARGIN;
        _qyParm_replyViewLayout = CGRectMake(richX, replyViewY, replyViewW, replyViewH);
        
        tempHeight = CGRectGetMaxY(_qyParm_replyViewLayout) + MARGIN;
    }
    
    _cellHeight = tempHeight + kScaleWidth(10);
    
}


@end

 








