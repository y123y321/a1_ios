
#import "QYCLA_VoiceRoomMessageContentLayout.h"
#import "QYCLA_VoiceRoomMessageGiftModel.h"
#import "QYCLA_VoiceRoomMessageBuyGuardModel.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_VoiceRoomMessageSpgcetravel.h"
#import "QYCLA_VoiceRoomMessageDragon.h"
#import "QYCLA_VoiceGameInfoModel.h"


@interface QYCLA_VoiceRoomMessageContentLayout ()
@property (strong, nonatomic) UIImageView *qyParm_jwImgView;

@end

@implementation QYCLA_VoiceRoomMessageContentLayout

@synthesize cellHeight = _cellHeight;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model {
    self.model = model;
    
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] init];
    
    UIFont *font = kGlobelRegularFont(12);
    UIColor *wColor = kColor(0xffffff);
    UIColor *yColor = kYellowColor;
    UIColor *bColor = kBlueColor;
    

    if (model.messageType == YZEVoiceRoomMessageAllNotice) {
        [string appendAttributedString:model.content_attr];
        string.yy_font = font;
    }else if (model.messageType == YZEVoiceRoomMessageCollection) {
        NSMutableAttributedString *qyParm_toUser = [[NSMutableAttributedString alloc] initWithString:model.content];
        qyParm_toUser.yy_font = font;
        qyParm_toUser.yy_color = wColor;
        string = qyParm_toUser;
    }else if (model.messageType == YZEVoiceRoomMessageBuyGuard) {
        
        QYCLA_VoiceRoomMessageBuyGuardModel *qyParm_guardModel = (QYCLA_VoiceRoomMessageBuyGuardModel *)model;
        
        NSMutableAttributedString *buyNickname = [[NSMutableAttributedString alloc] initWithString:qyParm_guardModel.fUser.user_nickname];
        buyNickname.yy_font = font;
        buyNickname.yy_color = wColor;
            
        if (qyParm_guardModel.fUser.user_id.isNotBlank) {
            
            [self qyFunc_showCardUser_id:qyParm_guardModel.fUser.user_id string:buyNickname];
        }
            
            
        [string appendAttributedString:buyNickname];
            
        NSMutableAttributedString *to = [[NSMutableAttributedString alloc] initWithString:@" 成为了 "];
        to.yy_font = font;
        to.yy_color = yColor;
        
        [string appendAttributedString:to];
            
            
        NSMutableAttributedString *hostNickname = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@ ", qyParm_guardModel.guard_user_nickname]];
        hostNickname.yy_font = font;
        hostNickname.yy_color = wColor;
        
        if (qyParm_guardModel.guard_user_id.isNotBlank) {
            
            [self qyFunc_showCardUser_id:qyParm_guardModel.guard_user_id string:hostNickname];
            
         
        }
        
        [string appendAttributedString:hostNickname];
            
        NSString *guardString;
        UIImage *guardImage;
        if ([qyParm_guardModel.guard_category isEqualToString:kHMD("gold")]) {

            guardString = @"的黄金守护";
            guardImage = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_gold")];

        } else if ([qyParm_guardModel.guard_category isEqualToString:kHMD("silver")]) {

            guardString = @"的白银守护";
            guardImage = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_silver")];

        } else if ([qyParm_guardModel.guard_category isEqualToString:kHMD("bronze")]) {

            guardString = @"的青铜守护";
            guardImage = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_bronze")];

        }
        
         NSMutableAttributedString *qyParm_guardType = [[NSMutableAttributedString alloc] initWithString:guardString];
         qyParm_guardType.yy_font = font;
        qyParm_guardType.yy_color = yColor;
         
         [string appendAttributedString:qyParm_guardType];
        
            

            NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:guardImage contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(24), kScaleWidth(24)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
            [string appendAttributedString:attachText];
            
       
        
    } else if (model.messageType == YZEVoiceRoomMessageGameInfoMessage) {
        
        //游戏IM消息
        QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = (QYCLA_VoiceRoomMessageGiftModel *)model;

        if (qyParm_giftModel.msg.isNotBlank) {
            NSMutableAttributedString *attrStr = [[NSMutableAttributedString alloc] initWithData:[qyParm_giftModel.msg dataUsingEncoding:NSUnicodeStringEncoding] options:@{NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType} documentAttributes:nil error:nil];
            attrStr.yy_font = font;
            [string appendAttributedString:attrStr];
            
        }
    }else if (model.messageType == YZEVoiceRoomMessageSuperGift) {
        
        QYCLA_VoiceRoomMessageGiftModel *qyParm_giftModel = (QYCLA_VoiceRoomMessageGiftModel *)model;
        NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:@"官方公告:"];
        title.yy_font = font;
        title.yy_color = wColor;
        [string appendAttributedString:title];
        
        if (qyParm_giftModel.fUser.user_id.isNotBlank) {
            NSMutableAttributedString *sendNickname = [[NSMutableAttributedString alloc] initWithString:qyParm_giftModel.fUser.user_nickname];
            sendNickname.yy_font = font;
            sendNickname.yy_color = bColor;
            [self qyFunc_jumpToHomePageWithUser_id:qyParm_giftModel.fUser.user_id string:sendNickname];
            [string appendAttributedString:sendNickname];
        }
        
        //官方公告宝箱
        if (qyParm_giftModel.treasure_name.isNotBlank) {
            NSMutableAttributedString *send = [[NSMutableAttributedString alloc] initWithString:@" 送给 "];
            send.yy_font = font;
            send.yy_color = wColor;
            [string appendAttributedString:send];
            if (qyParm_giftModel.user_id.isNotBlank) {
                NSMutableAttributedString *recieveNickname = [[NSMutableAttributedString alloc] initWithString:qyParm_giftModel.user_nickname];
                recieveNickname.yy_font = font;
                recieveNickname.yy_color = bColor;
                [self qyFunc_jumpToHomePageWithUser_id:model.user_id string:recieveNickname];
                [string appendAttributedString:recieveNickname];
                [string yy_appendString:@" "];

            }
    
            UIImage *treasureLogoImg = [UIImage imageGetByGiftUrl:qyParm_giftModel.treasure_category qyParm_gift_name:qyParm_giftModel.treasure_name qyParm_gift_logo:qyParm_giftModel.treasure_icon];
            if (treasureLogoImg == nil) {
                treasureLogoImg = kUserImage;
                MJWeakSelf
                [UIImage imageGetByGiftUrl:qyParm_giftModel.treasure_category qyParm_gift_name:qyParm_giftModel.treasure_name qyParm_gift_logo:qyParm_giftModel.treasure_icon returnImgBlock:^(UIImage * _Nonnull img) {
                        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                            [weakSelf qyFunc_layoutWithModel:model];
                            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_voiceRoomMessageCommonRefreshCell:)]){
                                [weakSelf.delegate qyFunc_voiceRoomMessageCommonRefreshCell:weakSelf];
                            }
                        }];
                }];
            }
            
            NSMutableAttributedString *treasureLogoTest = [NSMutableAttributedString yy_attachmentStringWithContent:treasureLogoImg contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(25), kScaleWidth(25)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
            [string appendAttributedString:treasureLogoTest];
            

            [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"\n获得了 " color:wColor font:font]];
            
            UIImage *giftLogoImg = [UIImage imageGetByGiftUrl:qyParm_giftModel.gift_id qyParm_gift_name:qyParm_giftModel.gift_name qyParm_gift_logo:qyParm_giftModel.gift_logo];
            if (giftLogoImg == nil) {
                giftLogoImg = kUserImage;
                MJWeakSelf
                [UIImage imageGetByGiftUrl:qyParm_giftModel.gift_id qyParm_gift_name:qyParm_giftModel.gift_name qyParm_gift_logo:qyParm_giftModel.gift_logo returnImgBlock:^(UIImage * _Nonnull img) {
                        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                            [weakSelf qyFunc_layoutWithModel:model];
                            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_voiceRoomMessageCommonRefreshCell:)]){
                                [weakSelf.delegate qyFunc_voiceRoomMessageCommonRefreshCell:weakSelf];
                            }
                        }];
                }];
            }
            
            
            NSMutableAttributedString *giftLogoText = [NSMutableAttributedString yy_attachmentStringWithContent:giftLogoImg contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(25), kScaleWidth(25)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
            [string appendAttributedString:giftLogoText];
            
            [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" x%@ ",qyParm_giftModel.gift_number] color:wColor font:font]];
        }else{
            NSMutableAttributedString *send = [[NSMutableAttributedString alloc] initWithString:@" 对 "];
            send.yy_font = font;
            send.yy_color = wColor;
            [string appendAttributedString:send];
            if (qyParm_giftModel.user_id.isNotBlank) {
                NSMutableAttributedString *recieveNickname = [[NSMutableAttributedString alloc] initWithString:qyParm_giftModel.user_nickname];
                recieveNickname.yy_font = font;
                recieveNickname.yy_color = bColor;
                [self qyFunc_jumpToHomePageWithUser_id:model.user_id string:recieveNickname];
                [string appendAttributedString:recieveNickname];
                [string yy_appendString:@" "];
            }
            
            NSString *str3 = @"壕刷 ";
            if (qyParm_giftModel.send_gift_text.isNotBlank) {
                str3 = [NSString stringWithFormat:@"%@，%@",qyParm_giftModel.send_gift_text,str3];
            }
            NSMutableAttributedString *send2 = [[NSMutableAttributedString alloc] initWithString:str3];
            send2.yy_font = font;
            send2.yy_color = wColor;
            [string appendAttributedString:send2];

            NSMutableAttributedString *content = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@（%@%@）x%@ ", qyParm_giftModel.gift_name, qyParm_giftModel.gift_coin, kCoinName, qyParm_giftModel.gift_number]];
            content.yy_font = font;
            content.yy_color = yColor;
            [string appendAttributedString:content];
            
            NSMutableAttributedString *send5 = [[NSMutableAttributedString alloc] initWithString:@""];

            send5.yy_font = font;
            send5.yy_color = wColor;
            [string appendAttributedString:send5];
        }
    }else {
        if (model.messageType == YZEVoiceRoomMessageSystemNotice || model.messageType == YZEVoiceRoomMessageNowLiveNotice) {
            if (model.content.isNotBlank) {
                NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:model.messageType == YZEVoiceRoomMessageNowLiveNotice?@"本期话题:": @"官方公告:"];
                title.yy_font = font;
                title.yy_color = wColor;
                [string appendAttributedString:title];
                NSMutableAttributedString *content = [[NSMutableAttributedString alloc] initWithString:model.content];
                content.yy_font = font;
                content.yy_color = yColor;
                if (model.messageType == YZEVoiceRoomMessageNowLiveNotice) {
                    content.yy_color = wColor;
                }
                [string appendAttributedString:content];
            }
        } else if (model.messageType == YZEVoiceRoomMessageSystemJwNotice) {
            NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:@"系统通知:"];
            title.yy_font = font;
            title.yy_color = kColor(0xffffff);
            [string appendAttributedString:title];
            NSMutableAttributedString *content = [[NSMutableAttributedString alloc] initWithString:model.content];
            content.yy_font = font;
            content.yy_color = kGreenColor;
            [string appendAttributedString:content];
        }else if (model.messageType == YZEVoiceRoomMessageWelcome) {
            if (model.content.isNotBlank) {
                NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:model.content];
                title.yy_font = font;
                title.yy_color = wColor;
                [string appendAttributedString:title];
            }
            
        }else if (model.messageType == YZEVoiceRoomMessageEnter) {
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];

        if ([model.user_show_new isEqualToString:@"Y"]) {
            NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:model.user_agent_category] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:font alignment:YYTextVerticalAlignmentCenter];

            [string appendAttributedString:attachText];
            [string appendAttributedString:blank];
        }
        if (model.user_nobility_source.isNotBlank) {
            NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:self.qyParm_jwImgView contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
            [string appendAttributedString:attachText];
            [string appendAttributedString:blank];
            [self.qyParm_jwImgView qyFunc_setImageWithUrl:model.user_nobility_source];
        }
        NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[model.user_rich_level qyFunc_returnRichLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
        [string appendAttributedString:qyParm_rich];
        [string appendAttributedString:blank];
        
        NSMutableAttributedString *qyParm_toUser = [[NSMutableAttributedString alloc] initWithString:model.user_nickname.isNotBlank ? model.user_nickname : @" "];
        qyParm_toUser.yy_font = font;
        qyParm_toUser.yy_color = bColor;
        if (model.user_id.isNotBlank) {
            [self qyFunc_showCardUser_id:model.user_id string:qyParm_toUser];
        }
        if (model.invite_user_id.isNotBlank && ![model.invite_user_id isEqualToString:@"0"]) {




            qyParm_toUser.yy_color = bColor;
        }
        [string appendAttributedString:qyParm_toUser];
        NSMutableAttributedString *roomtitle = [[NSMutableAttributedString alloc] initWithString:@" "];



        NSString *inRoom = @"进入房间";
        
        if ([model.is_all_notice isEqualToString:@"Y"]) {

            inRoom = [NSString stringWithFormat:@"通过 全服广播 %@",inRoom];
            [roomtitle yy_appendString:inRoom];
            roomtitle.yy_font = font;
            roomtitle.yy_color = wColor;
        }else{
            if (model.enter_room_day_number.intValue > 1) {
                inRoom = [NSString stringWithFormat:@"连续%@天%@",@(model.enter_room_day_number.intValue).stringValue,inRoom];
            }
            [roomtitle yy_appendString:inRoom];
            roomtitle.yy_font = font;
            roomtitle.yy_color = wColor;
            
            if (model.invite_user_id.isNotBlank && ![model.invite_user_id isEqualToString:@"0"]) {


                roomtitle.yy_color = yColor;
                NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:@" 踩着 "];
                title.yy_font = font;
                title.yy_color = wColor;
                [string appendAttributedString:title];
                NSMutableAttributedString *qyParm_fromUser = [[NSMutableAttributedString alloc] initWithString:model.invite_user_nickname.isNotBlank ? model.invite_user_nickname : @" "];


                qyParm_fromUser.yy_font = font;
                qyParm_fromUser.yy_color = bColor;
                if (model.invite_user_nickname.isNotBlank) {
                    [self qyFunc_showCardUser_id:model.invite_user_id string:qyParm_fromUser];
                }
                [string appendAttributedString:qyParm_fromUser];
            }

        }

        [string appendAttributedString:roomtitle];
    } else if (model.messageType == YZEVoiceRoomMessageRedBag){
            NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("room_msg_cell_red_bag_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(10), kScaleWidth(14)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];

            [string appendAttributedString:attachText];
            NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@"  "];



            [string appendAttributedString:blank];
                                   



            NSString *qyParm_str = [model.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]?@"你":model.user_nickname;
            qyParm_str = [qyParm_str stringByAppendingString:@" 领了"];
            NSString *right = model.invite_user_nickname.isNotBlank ? model.invite_user_nickname : @"";




            if ([model.invite_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                right = @"你";
            }
            if ([model.invite_user_id isEqualToString:model.user_id]) {
                right = @"自己";
            }
            qyParm_str = [qyParm_str stringByAppendingString:right];
            qyParm_str = [qyParm_str stringByAppendingString:@"的"];

            NSMutableAttributedString *qyParm_toUser = [[NSMutableAttributedString alloc] initWithString:qyParm_str];
            qyParm_toUser.yy_font = font;
            qyParm_toUser.yy_color = wColor;

            [string appendAttributedString:qyParm_toUser];

            [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@" 红包 " color:kColor(0xFFCE37) font:font]];
            if ([model.content isEqualToString:kHMD("over")]) {

                [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@" 红包已被领完" color:wColor font:font]];
            }
        }else if (model.messageType == YZEVoiceRoomMessageOpenTreasure){
            
        }
    }


        
    CGFloat maxWidth = kScaleWidth(280);
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(maxWidth, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:string];
    
    _qyParm_contentTextLayout = layout;
    
    CGFloat contentX = PADDING_WIDTH;
    CGFloat contentY = PADDING_HEIGHT;
    CGFloat qyParm_contentW = layout.textBoundingSize.width;
    CGFloat qyParm_contentH = layout.textBoundingSize.height;
    _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);
    
    
    CGFloat bubbleX = kMargin15;
    CGFloat bubbleY = 0;
    CGFloat bubbleW = CGRectGetMaxX(_qyParm_contentLayout) + PADDING_WIDTH;
    CGFloat bubbleH = CGRectGetMaxY(_qyParm_contentLayout) + PADDING_HEIGHT;
    _qyParm_bubbleLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
    
  
    
    _cellHeight = CGRectGetMaxY(_qyParm_bubbleLayout) + MORE_HEIGHT;
   
    if (model.messageType == YZEVoiceRoomMessageFreePop || model.messageType == YZEVoiceRoomMessagePKInvite) {
        _cellHeight = kScaleWidth(28) + MORE_HEIGHT;
    }
 
}



- (void)qyFunc_layoutWithModel2:(QYCLA_VoiceRoomMessageCommonModel *)model{
    self.model = model;
    
    if (model.content.isNotBlank) {
        
        
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:model.content];
        
        NSArray *arr = [model.content componentsSeparatedByString:@" "];

        if (arr.count > 1) {
            NSString *text = arr.lastObject;
            
            NSString *nameText = [model.content substringToIndex:(model.content.length - text.length - 1)];
            
            
            string = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(nameText, @" ") color:kBlueColor font:kGlobelRegularFont(12)];

            if (model.user_id.isNotBlank) {
                [self qyFunc_showCardUser_id:model.user_id string:string];
            }
            
            
            [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:text color:kWhiteColor font:kGlobelRegularFont(12)]];
        }else{
            string.yy_color = kYellowColor;
        }
        string.yy_font = kGlobelRegularFont(12);
        
        
        CGFloat maxWidth = kScaleWidth(280);
        
        YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(maxWidth, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:string];
        
        _qyParm_contentTextLayout = layout;

        
        CGFloat contentX = PADDING_WIDTH;
        CGFloat contentY = PADDING_HEIGHT;
        CGFloat qyParm_contentW = layout.textBoundingSize.width;
        CGFloat qyParm_contentH = layout.textBoundingSize.height;
        _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);
        
        
        CGFloat bubbleX = kMargin15;
        CGFloat bubbleY = 0;
        CGFloat bubbleW = CGRectGetMaxX(_qyParm_contentLayout) + PADDING_WIDTH;
        CGFloat bubbleH = CGRectGetMaxY(_qyParm_contentLayout) + PADDING_HEIGHT;
        _qyParm_bubbleLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
        
      
        
        _cellHeight = CGRectGetMaxY(_qyParm_bubbleLayout) + MORE_HEIGHT;
   } else {
        _qyParm_contentLayout = CGRectZero;
        _cellHeight = 0;;
    }

}
-(UIImageView *)qyParm_jwImgView{
    if (!_qyParm_jwImgView) {
        _qyParm_jwImgView = [[UIImageView alloc] init];
        _qyParm_jwImgView.contentMode = UIViewContentModeScaleAspectFill;
        _qyParm_jwImgView.size = CGSizeMake(kKnighthoodICONHEIGHT, kKnighthoodICONHEIGHT);
    }
    return _qyParm_jwImgView;
}
@end

