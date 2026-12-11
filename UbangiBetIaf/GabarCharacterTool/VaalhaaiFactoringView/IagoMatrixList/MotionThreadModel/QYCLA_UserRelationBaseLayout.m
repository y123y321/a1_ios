
#import "QYCLA_UserRelationBaseLayout.h"

@implementation QYCLA_UserRelationBaseLayout

- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    _nickname = qyParm_baseModel.user_nickname;
    
    
    
    _qyParm_sex = [qyParm_baseModel.user_gender qyFunc_returnSexImageNamedWithUserGender];
    
    
    _qyParm_rich = [qyParm_baseModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_baseModel.user_charm_level qyFunc_returnCharmLevelImageName];
    
    
    CGFloat avatarW = kScaleWidth(52);
    CGFloat avatarH = kScaleWidth(52);
    CGFloat avatarX = kMargin15;
    CGFloat avatarY = (CELL_HEIGHT - avatarH) * 0.5;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat nicknameX = CGRectGetMaxX(_qyParm_avatarLayout) + kScaleWidth(22);
    
    CGFloat nicknameMaxWidth = CELL_WIDTH - nicknameX - kMargin15;
    
    CGSize nicknameSize = [_nickname qyFunc_sizeWithFont:kGlobelRegularFont(14) maxW:nicknameMaxWidth];
    
    
    CGFloat nicknameW = nicknameSize.width;
    CGFloat nicknameH = kScaleWidth(16);
    CGFloat userTypeH = kUSERROLEICONHEIGHT;
    CGFloat nickTypeMargin = kScaleWidth(13);
    
    CGFloat nicknameY = (CELL_HEIGHT - (nicknameH + userTypeH + nickTypeMargin)) * 0.5;
    
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    CGFloat qyParm_templeX = nicknameX;
    
    CGFloat userTypeY = CGRectGetMaxY(_qyParm_nicknameLayout) + nickTypeMargin;
    
    if ([qyParm_baseModel.user_role_flg qyFunc_returnUserRole].isNotBlank) {
        
        CGFloat userTypeX = qyParm_templeX;
        CGFloat userTypeW = kUSERROLEICONWIDTH;
        _qyParm_userTypeLayout = CGRectMake(userTypeX, userTypeY, userTypeW, userTypeH);
        
        qyParm_templeX = CGRectGetMaxX(_qyParm_userTypeLayout) + kScaleWidth(5);
        
    } else {
        _qyParm_userTypeLayout = CGRectZero;
    }
    
    
    
    CGFloat sexH = kSEXICONHEIGHT;
    CGFloat sexX = kSEXANDAGEPADDING + CGRectGetMaxX(_qyParm_nicknameLayout);
    CGFloat sexY = nicknameY + (nicknameH - sexH) * 0.5;
    CGFloat sexW = kSEXICONWIDTH;
    _qyParm_sexLayout = CGRectMake(sexX, sexY, sexW, sexH);
    
    CGFloat liangW = kNUMBERICONWIDTH;
    CGFloat liangH = kNUMBERICONHEIGHT;
    CGFloat liangX = qyParm_templeX;
    CGFloat liangY = userTypeY + (userTypeH - liangH) * 0.5;
    if (qyParm_baseModel.user_number.length > 7) {
        liangW = 0;
        liangH = 0;
    }
    _qyParm_lHLayout = CGRectMake(liangX, liangY, liangW, liangH);
    
    CGFloat jwW = kKnighthoodICONWIDTH;
    CGFloat jwH = kKnighthoodICONHEIGHT;
    CGFloat jwX = liangX + liangW + kScaleWidth(5);
    CGFloat jwY = userTypeY + (userTypeH - jwH) * 0.5;
    
    if (!qyParm_baseModel.user_nobility_source.isNotBlank) {
         jwW = 0;
         jwH = 0;
    }
    
    _qyParm_jwLayout = CGRectMake(jwX, jwY, jwW, jwH);
    
    qyParm_templeX = CGRectGetMaxX(_qyParm_jwLayout) + kScaleWidth(4);
    
    CGFloat richW = kLEVELICONWIDTH;
    CGFloat richH = kLEVELICONHEIGHT;
    CGFloat richX = qyParm_templeX;
    CGFloat richY = userTypeY + (userTypeH - richH) * 0.5;
    _qyParm_richLayout = CGRectMake(richX, richY, richW, richH);
    
    CGFloat charmX = CGRectGetMaxX(_qyParm_richLayout) + kScaleWidth(6);
    CGFloat charmY = richY;
    CGFloat charmW = richW;
    CGFloat charmH = richH;
    _qyParm_charmLayout = CGRectMake(charmX, charmY, charmW, charmH);
    
}


@end
