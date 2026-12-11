#define MARGIN_16 kScaleWidth(16)
#import "QYCLA_HNCommentReplyLayout.h"

@implementation QYCLA_HNCommentReplyLayout


- (void)qyFunc_layoutWithReplyModel:(HNCommentReplyModel *)qyParm_replyModel {
    self.qyParm_replyModel = qyParm_replyModel;
    
    _qyParm_avatarUrl = [NSURL URLWithString:qyParm_replyModel.user_avatar];
    _qyParm_nicknameString = qyParm_replyModel.user_nickname;

    _qyParm_rich = [qyParm_replyModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_replyModel.user_charm_level qyFunc_returnCharmLevelImageName];
    
    
    
    _qyParm_ageString = qyParm_replyModel.user_age.isNotBlank ? qyParm_replyModel.user_age : @"22";




    
        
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
        
        

    
    NSMutableAttributedString *replayString = [[NSMutableAttributedString alloc] init];
    
    UIFont *font = kGlobelRegularFont(14);
    
    if (qyParm_replyModel.at_user_id.isNotBlank && ![qyParm_replyModel.at_user_id isEqualToString:@"0"]) {




        
         NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"@%@ ", qyParm_replyModel.at_user_nickname]];
        nickname.yy_color = kTitleColor999;
        nickname.yy_font = font;
        
        [replayString appendAttributedString:nickname];
    }
    
    NSMutableAttributedString *content =  [qyParm_replyModel.reply_content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:font].mutableCopy;
    content.yy_font = font;
    content.yy_color = kTitleColor222;

    [replayString appendAttributedString:content];
    

 
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(commentLabelW, 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:replayString];
    
    _qyParm_replyTextLayout = attributedLayout;
    

    CGFloat commentLabelY = CGRectGetMaxY(_qyParm_userLevelViewLayout) + kScaleWidth(6);
    CGFloat commentLabelH = attributedLayout.textBoundingSize.height;
    _qyParm_replyLabelLayout = CGRectMake(commentLabelX, commentLabelY, commentLabelW, commentLabelH);
    
    
    
    
    CGFloat tempHeight = CGRectGetMaxY(_qyParm_replyLabelLayout);
    
    CGFloat timeLabelW = kScaleWidth(200);
    CGFloat timeLabelH = avatarImageViewH - nicknameLabelH;
    _qyParm_timeLabelLayout = CGRectMake(timeLabelX, tempHeight + kScaleWidth(6), timeLabelW, timeLabelH);
    tempHeight += timeLabelH;
    tempHeight += MARGIN_16;
    _cellHeight = tempHeight;

}


@end

 









