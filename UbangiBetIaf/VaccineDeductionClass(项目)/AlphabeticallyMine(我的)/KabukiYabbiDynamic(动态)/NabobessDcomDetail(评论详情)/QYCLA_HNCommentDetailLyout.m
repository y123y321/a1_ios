#define MARGIN_16 kScaleWidth(16)
#import "QYCLA_HNCommentDetailLyout.h"

@implementation QYCLA_HNCommentDetailLyout


- (void)qyFunc_layoutWithCommentModel:(HNZoneDetailCommentsModel *)qyParm_commentModel {
    self.qyParm_commentModel = qyParm_commentModel;
    
    
    
    _qyParm_avatarUrl = [NSURL URLWithString:qyParm_commentModel.user_avatar];
    _qyParm_nicknameString = qyParm_commentModel.user_nickname;
    _qyParm_commentString = qyParm_commentModel.comment_content;
    
    _qyParm_ageString = qyParm_commentModel.user_age;
        
        CGFloat avatarImageViewX = kMargin15;
        CGFloat avatarImageViewY = kScaleWidth(12);
        CGFloat avatarImageViewW = kScaleWidth(40);
        CGFloat avatarImageViewH = kScaleWidth(40);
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
        CGFloat commentLabelW = kWidth - commentLabelX - kMargin15;
        
        
        NSMutableAttributedString *attributed = [_qyParm_commentString qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(14)].mutableCopy;
        
        attributed.yy_font = kGlobelRegularFont(14);
        attributed.yy_color = kTitleColor222;
        
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(commentLabelW, 9999)];
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
        
        _qyParm_commentTextLayout = attributedLayout;

        CGFloat commentLabelY = CGRectGetMaxY(_qyParm_userLevelViewLayout) + kScaleWidth(6);
        CGFloat commentLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_commentLabelLayout = CGRectMake(commentLabelX, commentLabelY, commentLabelW, commentLabelH);
        
        
        CGFloat followButtonY = nicknameLabelY;
        CGFloat followButtonW = kScaleWidth(50) + kMargin15;
        CGFloat followButtonH = nicknameLabelH;
        CGFloat followButtonX = kWidth - followButtonW;
        _qyParm_followButtonLayout = CGRectMake(followButtonX, followButtonY, followButtonW, followButtonH);
        



        CGFloat tempHeight = CGRectGetMaxY(_qyParm_commentLabelLayout);
        
        CGFloat timeLabelW = kScaleWidth(200);
        CGFloat timeLabelH = avatarImageViewH - nicknameLabelH;
        _qyParm_timeLabelLayout = CGRectMake(timeLabelX, tempHeight + kScaleWidth(6), timeLabelW, timeLabelH);
        tempHeight += timeLabelH;
        tempHeight += MARGIN_16;
        _cellHeight = tempHeight;
    
}


@end

 









