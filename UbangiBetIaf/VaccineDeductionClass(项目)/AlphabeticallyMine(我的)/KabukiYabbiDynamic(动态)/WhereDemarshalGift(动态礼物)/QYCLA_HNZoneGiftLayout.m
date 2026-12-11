#define MARGIN_15 kScaleWidth(15)
#define MARGIN_16 kScaleWidth(16)
#import "QYCLA_HNZoneGiftLayout.h"

@implementation QYCLA_HNZoneGiftLayout

- (void)qyFunc_layoutWithGiftModel:(HNZoneGiftModel *)qyParm_giftModel {
    self.qyParm_giftModel = qyParm_giftModel;
    
    
    _qyParm_avatarUrl = [NSURL URLWithString:qyParm_giftModel.user_avatar];
    _qyParm_nicknameString = qyParm_giftModel.user_nickname;
    _qyParm_contentString = [NSString stringWithFormat:@"送了%@个%@", qyParm_giftModel.gift_num, qyParm_giftModel.gift_name];
    
    _qyParm_giftUrl = [NSURL URLWithString:qyParm_giftModel.gift_logo];

    _qyParm_ageString = qyParm_giftModel.user_age;
    
    _qyParm_rich = [qyParm_giftModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_giftModel.user_charm_level qyFunc_returnCharmLevelImageName];

    
    CGFloat avatarImageViewX = MARGIN_15;
    CGFloat avatarImageViewY = MARGIN_16;
    CGFloat avatarImageViewW = COMMENT_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = COMMENT_AVATAR_WIDTH_HEIGHT;
    _qyParm_avatarImageViewLayout = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    

    
    CGSize nicknameSize = [_qyParm_nicknameString qyFunc_sizeWithFont:kGlobelMediumFont(14)];
    CGFloat nicknameLabelX = CGRectGetMaxX(_qyParm_avatarImageViewLayout) + kScaleWidth(6);
    CGFloat nicknameLabelY = avatarImageViewY;
    CGFloat nicknameLabelW = nicknameSize.width;
    CGFloat nicknameLabelH = kScaleWidth(20);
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
    
    
    
    CGFloat contentLabelX = nicknameLabelX;
    CGFloat contentLabelY = CGRectGetMaxY(_qyParm_nicknameLabelLayout);
    
    _qyParm_userLevelViewLayout = CGRectMake(contentLabelX, contentLabelY, 0, kScaleWidth(25));
    
    CGFloat contentLabelW = kScaleWidth(245);
    CGFloat contentLabelH = kScaleWidth(20);
    _qyParm_contentLabelLayout = CGRectMake(contentLabelX, CGRectGetMaxY(_qyParm_userLevelViewLayout) + kScaleWidth(4), contentLabelW, contentLabelH);
    
    
    CGFloat giftImageViewW = kScaleWidth(50);
    CGFloat giftImageViewX = kWidth - giftImageViewW - MARGIN_16;
    CGFloat giftImageViewH = kScaleWidth(50);
    CGFloat giftImageViewY = kScaleWidth(25);
    _qyParm_giftImageViewLayout = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
}

@end

 








