#define MARGIN  kScaleWidth(16)
#define REPLY_MARGIN  kScaleWidth(8)
#import "QYCLA_HNMyZoneCommentLayout.h"

@implementation QYCLA_HNMyZoneCommentLayout

- (void)qyFunc_layoutWithModel:(HNMyZoneCommentModel *)qyParm_commentModel {
    self.qyParm_commentModel = qyParm_commentModel;
    
    _qyParm_nicknameString = qyParm_commentModel.comment_user_nickname;
    _qyParm_ageString = qyParm_commentModel.comment_user_age;
    
    _qyParm_rich = [qyParm_commentModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_commentModel.user_charm_level qyFunc_returnCharmLevelImageName];

    _qyParm_contentString = qyParm_commentModel.comment_content;
    
    
    _qyParm_replyString = qyParm_commentModel.short_posts_word;
    
    _qyParm_replyNicknameString = qyParm_commentModel.user_nickname;
    
    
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


   CGFloat richW = kLEVELICONWIDTH;
   CGFloat richH = kLEVELICONHEIGHT;
   CGFloat richX = CGRectGetMaxX(_qyParm_sexImageViewLayout) + kScaleWidth(6);
   CGFloat richY = sexImageViewY + (sexImageViewH - richH) * 0.5;
   _qyParm_richLayout = CGRectMake(richX, richY, richW, richH);
   
   CGFloat charmX = CGRectGetMaxX(_qyParm_richLayout) + kScaleWidth(6);
   CGFloat charmY = richY;
   CGFloat charmW = richW;
   CGFloat charmH = richH;
   _qyParm_charmLayout = CGRectMake(charmX, charmY, charmW, charmH);
    
    CGFloat timeLabelX = nicknameLabelX;
    CGFloat timeLabelY = CGRectGetMaxY(_qyParm_nicknameLabelLayout);
    CGFloat timeLabelW = kScaleWidth(180);
    CGFloat timeLabelH = avatarImageViewH - nicknameLabelH;
    _qyParm_timeLabelLayout = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    

    CGFloat tempHeight = CGRectGetMaxY(_qyParm_avatarImageViewLayout) + kScaleWidth(8);
    
    if (_qyParm_contentString.length > 0) {
        
        NSMutableAttributedString *attributed = [_qyParm_contentString qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(12)].mutableCopy;
        
        
        attributed.yy_font = kGlobelRegularFont(12);
        attributed.yy_color = kTitleColor222;
        
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kWidth - MARGIN * 2, 9999)];
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
        
        _qyParm_contentTextLayout = attributedLayout;
        
        CGFloat contentLabelX = MARGIN;
        CGFloat contentLabelY = tempHeight;
        CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
        CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
        
        tempHeight = CGRectGetMaxY(_qyParm_contentLabelLayout) + kScaleWidth(8);
        
    }
    
    if (_qyParm_replyString.length > 0) {
        CGFloat replyViewX = MARGIN;
        CGFloat replyViewY = tempHeight;
        CGFloat replyViewW = kWidth - MARGIN * 2;
        
        CGFloat replyTempleHeight = 0;
   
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
        _qyParm_replyViewLayout = CGRectMake(replyViewX, replyViewY, replyViewW, replyViewH);
        
        tempHeight = CGRectGetMaxY(_qyParm_replyViewLayout) + MARGIN;
    }
    
    _cellHeight = tempHeight + kScaleWidth(10);
}


@end

 








