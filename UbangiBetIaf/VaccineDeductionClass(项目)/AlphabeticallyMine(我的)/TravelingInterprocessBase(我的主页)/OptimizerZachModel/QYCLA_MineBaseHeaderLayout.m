
#import "QYCLA_MineBaseHeaderLayout.h"

@implementation QYCLA_MineBaseHeaderLayout

- (void)qyFunc_layoutWithModel:(QYCLA_UserModel *)qyParm_userModel {
    self.qyParm_userModel = qyParm_userModel;
    
    CGFloat viewWith = kWidth;
    
    if (!qyParm_userModel.user_status.isNotBlank) {
        qyParm_userModel.user_status = @"";




    }
    
    _qyParm_online = [qyParm_userModel.user_status qyFunc_returnUserOnlineStaus];
    _qyParm_bigColor = [qyParm_userModel.user_status qyFunc_returnUserOnlineBigCircleColor];
    _qyParm_smallColor = [qyParm_userModel.user_status qyFunc_returnUserOnlineSmallCircleColor];
   
    
    _nickname = qyParm_userModel.user_nickname;
    _qyParm_idString = [NSString stringWithFormat:@"ID:%@", qyParm_userModel.user_number];
    
    _qyParm_sex = [qyParm_userModel.user_gender qyFunc_returnSexImageNamedWithUserGender];
    _qyParm_age = [qyParm_userModel.user_birth qyFunc_returnAgeWithUserBirth];
    _qyParm_sexAndAgeColor = [qyParm_userModel.user_gender qyFunc_returnSexAndAgeViewColorWithUserGender];
    
    _qyParm_follow = [NSString stringWithFormat:@"%@", qyParm_userModel.user_follow_total];
    _qyParm_fans = [NSString stringWithFormat:@"%@", qyParm_userModel.user_fans_total];
    _qyParm_dynamic = [NSString stringWithFormat:@"%@", qyParm_userModel.user_posts_total];
    
    _qyParm_rich = [qyParm_userModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_userModel.user_charm_level qyFunc_returnCharmLevelImageName];
    
    CGFloat avatarW = kScaleWidth(65);
    CGFloat avatarH = kScaleWidth(65);
    CGFloat avatarX = viewWith - kScaleWidth(47) - avatarW;
    CGFloat avatarY = kScaleWidth(7);
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    CGFloat editW = kScaleWidth(39);
    CGFloat editX = viewWith - editW;
    CGFloat editY = avatarY;
    CGFloat editH = avatarH;
    _qyParm_editLayout = CGRectMake(editX, editY, editW, editH);
    
    
    CGSize onlineSize = [_qyParm_online qyFunc_sizeWithFont:kGlobelMediumFont(12)];
    
    CGFloat onlineW = onlineSize.width;
    
    CGFloat statusW = kScaleWidth(8);
    
    CGFloat nicknameX = kScaleWidth(15);
    CGFloat margin = kScaleWidth(4);
    
    CGFloat nicknameMaxWidth = avatarX - nicknameX * 3  - kSEXANDAGEPADDING - kSEXICONWIDTH;
    
    CGSize nicknameSize = [_nickname qyFunc_sizeWithFont:kGlobelMediumFont(22) maxW:nicknameMaxWidth];
    
     CGFloat nicknameH = kScaleWidth(25);
    CGFloat idH = kScaleWidth(15);
    CGFloat nickAndIdMargin = kScaleWidth(9);
    CGFloat sexAndAgeH = kLEVELICONHEIGHT;
    CGFloat idAndSexMargin = kScaleWidth(11);
    
    CGFloat nicknameY = avatarY + (avatarH - nicknameH - idH - nickAndIdMargin - sexAndAgeH - idAndSexMargin) * 0.5;
    CGFloat nicknameW = nicknameSize.width;
   
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    CGFloat statusH = kScaleWidth(8);
    CGFloat statusX = CGRectGetMaxX(_qyParm_nicknameLayout) + nicknameX;
    CGFloat statusY = nicknameY + (nicknameH - statusH) * 0.5;
    _qyParm_statusLayout = CGRectMake(statusX, statusY, statusW, statusH);
    
    CGFloat onlineX = CGRectGetMaxX(_qyParm_statusLayout) + margin;
    CGFloat onlineY = nicknameY;
    CGFloat onlineH = nicknameH;
    _qyParm_onlineLayout = CGRectMake(onlineX, onlineY, onlineW, onlineH);
    
    
    
    CGFloat idY = CGRectGetMaxY(_qyParm_nicknameLayout) + nickAndIdMargin;
    
    CGFloat qyParm_templeX = nicknameX;
    if ([qyParm_userModel.user_number qyFunc_isSpecialNumber]) {
        CGFloat numberIconW = kNUMBERICONWIDTH;
        CGFloat numberIconH = kNUMBERICONHEIGHT;
        CGFloat numberIconX = qyParm_templeX;
        CGFloat numberIconY = idY + (idH - numberIconH) * 0.5;
        _numberIconLayout = CGRectMake(numberIconX, numberIconY, numberIconW, numberIconH);
        
        qyParm_templeX = CGRectGetMaxX(_numberIconLayout) + kScaleWidth(9);
    }
    
    
    CGFloat idX = qyParm_templeX;
    CGFloat idW = avatarX - nicknameX * 2;
    
    _qyParm_idLayout = CGRectMake(idX, idY, idW, idH);
    

    
    CGFloat sexH = kSEXICONHEIGHT;
    CGFloat sexX = kSEXANDAGEPADDING + CGRectGetMaxX(_qyParm_nicknameLayout);
    CGFloat sexY = nicknameY + (nicknameH - sexH) * 0.5;
    CGFloat sexW = kSEXICONWIDTH;
    _qyParm_sexLayout = CGRectMake(sexX, sexY, sexW, sexH);
    
 

    
    CGFloat richW = kLEVELICONWIDTH;
    CGFloat richH = kLEVELICONHEIGHT;
    CGFloat richX = nicknameX;
    CGFloat richY = CGRectGetMaxY(_qyParm_idLayout) + idAndSexMargin;
    _qyParm_richLayout = CGRectMake(richX, richY, richW, richH);
    
    CGFloat charmX = CGRectGetMaxX(_qyParm_richLayout) + kScaleWidth(6);
    CGFloat charmY = richY;
    CGFloat charmW = richW;
    CGFloat charmH = richH;
    _qyParm_charmLayout = CGRectMake(charmX, charmY, charmW, charmH);
    
    CGFloat functionViewW = kScaleWidth(371);
    CGFloat functionViewH = kScaleWidth(92);
    CGFloat functionViewX = (viewWith - functionViewW) * 0.5;
    CGFloat functionViewY = CGRectGetMaxY(_qyParm_avatarLayout) + kScaleWidth(9);
    _qyParm_functionViewLayout = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    CGFloat fansW = kScaleWidth(108);
    CGFloat fansX = (viewWith - fansW) * 0.5;
    CGFloat fansY = CGRectGetMaxY(_qyParm_avatarLayout) + kScaleWidth(9);
    CGFloat fansH = kScaleWidth(92);
    _qyParm_fansLayout = CGRectMake(fansX, fansY, fansW, fansH);
    
    
    CGFloat followW = fansW;
    CGFloat followX = fansX - kScaleWidth(6) - followW;
    CGFloat followY = fansY;
    CGFloat followH = fansH;
    _qyParm_followLayout = CGRectMake(followX, followY, followW, followH);
    
    CGFloat centerX = kScaleWidth(15);
    CGFloat centerY = CGRectGetMaxY(_qyParm_functionViewLayout) + kScaleWidth(9);
    CGFloat centerW = kWidth - kScaleWidth(15) * 2;
    CGFloat centerH = kScaleWidth(55);
    _centerLayout = CGRectMake(centerX, centerY, centerW, centerH);
    
    
    CGFloat dynamicX = CGRectGetMaxX(_qyParm_fansLayout) + kScaleWidth(6);
    CGFloat dynamicY = fansY;
    CGFloat dynamicW = fansW;
    CGFloat dynamicH = fansH;
    _qyParm_dynamicLayout = CGRectMake(dynamicX, dynamicY, dynamicW, dynamicH);
    
    
    CGFloat coinX = kScaleWidth(15);
    CGFloat coinY = CGRectGetMaxY(_qyParm_avatarLayout) + kScaleWidth(180);
    CGFloat coinW = kScaleWidth(164);
    CGFloat coinH = kScaleWidth(67);
    _qyParm_coinLayout = CGRectMake(coinX, coinY, coinW, coinH);
    
    
    CGFloat earnW = coinW;
    CGFloat earnX = (viewWith - earnW - coinX);
    CGFloat earnY = coinY;
    CGFloat earnH = coinH;
    _qyParm_earnLayout = CGRectMake(earnX, earnY, earnW, earnH);
}


@end
