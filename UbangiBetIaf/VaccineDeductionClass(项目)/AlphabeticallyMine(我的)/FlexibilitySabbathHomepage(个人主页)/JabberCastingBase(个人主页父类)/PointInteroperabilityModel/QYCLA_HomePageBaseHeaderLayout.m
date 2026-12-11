
#import "QYCLA_HomePageBaseHeaderLayout.h"

@implementation QYCLA_HomePageBaseHeaderLayout

- (void)qyFunc_layoutWithModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    CGFloat viewWith = kWidth;
    
    if (!qyParm_baseModel.user_status.isNotBlank) {
        qyParm_baseModel.user_status = @"";




    }
    
    _qyParm_online = [qyParm_baseModel.user_status qyFunc_returnUserOnlineStaus];
    _qyParm_bigColor = [qyParm_baseModel.user_status qyFunc_returnUserOnlineBigCircleColor];
    _qyParm_smallColor = [qyParm_baseModel.user_status qyFunc_returnUserOnlineSmallCircleColor];
    
    _nickname = qyParm_baseModel.user_nickname.isNotBlank ? qyParm_baseModel.user_nickname : @"这是昵称";
    
    if ([qyParm_baseModel.user_written_off_flg isEqualToString:@"Y"]) {




        _nickname = @"已注销";
    } else if ([qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]) {




        _nickname = @"已封号";
    }

    _qyParm_idString = [NSString stringWithFormat:@"ID:%@", qyParm_baseModel.user_number.isNotBlank ? qyParm_baseModel.user_number : @"99999999"];
    
    _qyParm_sex = [qyParm_baseModel.user_gender qyFunc_returnSexImageNamedWithUserGender];
   
 
    _qyParm_follow = [NSString stringWithFormat:@"关注  %@", qyParm_baseModel.user_follow_total.isNotBlank ? qyParm_baseModel.user_follow_total : @"0"];

    
  
    _qyParm_fans = [NSString stringWithFormat:@"粉丝  %@", qyParm_baseModel.user_fans_total.isNotBlank ? qyParm_baseModel.user_fans_total : @"0"];


    _qyParm_rich = [qyParm_baseModel.user_rich_level qyFunc_returnRichLevelImageName];
    _qyParm_charm = [qyParm_baseModel.user_charm_level qyFunc_returnCharmLevelImageName];
    
    if (qyParm_baseModel.user_intro.isNotBlank) {
        _qyParm_textSignature = qyParm_baseModel.user_intro;
    } else {
        _qyParm_textSignature = @"这个人很懒，什么都没有留下~";
    }
    
    CGFloat cycleW = viewWith;
    CGFloat cycleH = viewWith;
    CGFloat cycleX = 0;
    CGFloat cycleY = 0;
    _qyParm_cycleLayout = CGRectMake(cycleX, cycleY, cycleW, cycleH);
    
    
    CGFloat cardW = kScaleWidth(367);
    CGFloat cardH = kScaleWidth(143);
    CGFloat cardX = (viewWith - cardW) * 0.5;
    CGFloat cardY = kScaleWidth(229);
    _qyParm_cardLayout = CGRectMake(cardX, cardY, cardW, cardH);
    
    
   

    CGFloat avatarH = kScaleWidth(65);
    CGFloat avatarY = kScaleWidth(30);
    if (qyParm_baseModel.user_enter_room.room_id.isNotBlank && ![qyParm_baseModel.user_enter_room.room_id isEqualToString:@"0"]) {




        
        CGFloat enterRoomH = kScaleWidth(22);
        CGFloat enterRoomX = 0;
        CGFloat enterRoomY = cardH - enterRoomH - kScaleWidth(11);
        CGFloat enterRoomW = 0;
        _qyParm_enterRoomLayout = CGRectMake(enterRoomX, enterRoomY, enterRoomW, enterRoomH);

    } else {
        
        avatarY = (cardH - avatarH) * 0.5;
        _qyParm_enterRoomLayout = CGRectZero;
    }

    
    CGFloat avatarW = kScaleWidth(65);
    CGFloat avatarX = CGRectGetMaxX(_qyParm_cardLayout) - kScaleWidth(33) - avatarW;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    
    
    CGFloat nicknameX = kScaleWidth(31);
    CGFloat margin = kScaleWidth(6.5);
    CGFloat onlineW = kONLINEWIDTH;
    
    CGFloat nicknameMaxWidth = avatarX - nicknameX - kSEXANDAGEPADDING - kSEXICONWIDTH;
    
    if ([qyParm_baseModel.user_online_flg isEqualToString:@"Y"]) {




        nicknameMaxWidth = nicknameMaxWidth - margin - onlineW;
    }

    CGFloat nicknameH = kScaleWidth(18);
    CGFloat nickandIdMargin = kScaleWidth(8);
    CGFloat idH = kScaleWidth(12);
    CGFloat sexAndIdMargin = kScaleWidth(9);
    CGFloat sexAndAgeH = kLEVELICONHEIGHT;
    
    CGFloat nicknameY = avatarY + (avatarH - nicknameH - nickandIdMargin - sexAndAgeH - sexAndIdMargin - idH) * 0.5;
    

    CGFloat nicknameW = [_nickname qyFunc_sizeWithFont:kGlobelMediumFont(22) maxW:nicknameMaxWidth].width;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    

    
    
    
    CGFloat idY = CGRectGetMaxY(_qyParm_nicknameLayout) + nickandIdMargin;
    CGFloat qyParm_templeX = nicknameX;
    if ([qyParm_baseModel.user_number qyFunc_isSpecialNumber]) {
       CGFloat numberIconW = kNUMBERICONWIDTH;
       CGFloat numberIconH = kNUMBERICONHEIGHT;
       CGFloat numberIconX = qyParm_templeX;
       CGFloat numberIconY = idY + (idH - numberIconH) * 0.5;
       _numberIconLayout = CGRectMake(numberIconX, numberIconY, numberIconW, numberIconH);
       
       qyParm_templeX = CGRectGetMaxX(_numberIconLayout) + kScaleWidth(9);
   }
    
    CGFloat idX = qyParm_templeX;
    CGFloat idW = nicknameMaxWidth;
    _qyParm_idLayout = CGRectMake(idX, idY, idW, idH);
    
    CGFloat sexH = kSEXICONHEIGHT;
    CGFloat sexX = kSEXANDAGEPADDING + CGRectGetMaxX(_qyParm_nicknameLayout);
    CGFloat sexY = nicknameY + (nicknameH - sexH) * 0.5;
    CGFloat sexW = kSEXICONWIDTH;
    _qyParm_sexLayout = CGRectMake(sexX, sexY, sexW, sexH);
    

    CGFloat onlineH = kONLINEHEIGHT;
    CGFloat onlineX = CGRectGetMaxX(_qyParm_sexLayout) + margin;
    CGFloat onlineY = nicknameY + (nicknameH - onlineH) * 0.5;
    _qyParm_onlineLayout = CGRectMake(onlineX, onlineY, onlineW, onlineH);
    
    CGFloat richW = kLEVELICONWIDTH;
    CGFloat richH = kLEVELICONHEIGHT;
    CGFloat richX = nicknameX;
    CGFloat richY = CGRectGetMaxY(_qyParm_idLayout) + sexAndIdMargin;
    _qyParm_richLayout = CGRectMake(richX, richY, richW, richH);
    
    CGFloat charmX = CGRectGetMaxX(_qyParm_richLayout) + kScaleWidth(6);
    CGFloat charmY = richY;
    CGFloat charmW = richW;
    CGFloat charmH = richH;
    _qyParm_charmLayout = CGRectMake(charmX, charmY, charmW, charmH);
    
    CGFloat tipsX = nicknameX;
    CGFloat tipsY = CGRectGetMaxY(_qyParm_idLayout) + sexAndIdMargin;
    CGFloat tipsW = CGRectGetMaxX(_qyParm_avatarLayout) - tipsX;
    CGFloat tipsH = kLEVELICONHEIGHT;
    _qyParm_tipsLayout = CGRectMake(tipsX, tipsY, tipsW, tipsH);
    
    CGFloat followW = kScaleWidth(106);
    CGFloat followX = 0;
    CGFloat followY = kScaleWidth(75);
    CGFloat followH = kScaleWidth(16);
    _qyParm_followLayout = CGRectMake(followX, followY, followW, followH);
    
    CGFloat fansX = CGRectGetMaxX(_qyParm_followLayout);
    CGFloat fansY = followY;
    CGFloat fansW = followW;
    CGFloat fansH = followH;
    _qyParm_fansLayout = CGRectMake(fansX, fansY, fansW, fansH);
    

    CGFloat textSignatureX = kScaleWidth(28);
    CGFloat textSignatureY = CGRectGetMaxY(_qyParm_followLayout) + kScaleWidth(11);
    CGFloat textSignatureW = viewWith - textSignatureX * 2;
    CGFloat textSignatureH = [_qyParm_textSignature qyFunc_sizeWithFont:kGlobelRegularFont(12) maxW:textSignatureW].height;
    _qyParm_textSignatureLayout = CGRectMake(textSignatureX, textSignatureY, textSignatureW, textSignatureH);

    
    CGFloat containerX = 0;
    CGFloat containerY = kScaleWidth(300);
    CGFloat containerW = viewWith - containerX * 2;
    CGFloat containerH = CGRectGetMaxY(_qyParm_textSignatureLayout) + kScaleWidth(30);
    _qyParm_containerLayout = CGRectMake(containerX, containerY, containerW, containerH);
    
    _viewHeight = CGRectGetMaxY(_qyParm_containerLayout);;
    
}

@end
