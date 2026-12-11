
#import "QYCLA_VoiceRoomMessageChatLayout.h"
#import "QYCLA_VoiceRoomTool.h"

@implementation QYCLA_VoiceRoomMessageChatLayout

@synthesize cellHeight = _cellHeight;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageChatModel *)model {
    self.model = model;
    self.qyParm_isRedBag = model.isRedBag;
    
    CGFloat maxWidth = kScaleWidth(280);
    
    
    CGFloat avatarX = kMargin15;
    CGFloat avatarY = 0;
    CGFloat avatarW = kScaleWidth(34);
    CGFloat avatarH = kScaleWidth(34);
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat qyParm_templeX = CGRectGetMaxX(_qyParm_avatarLayout) + kScaleWidth(4);
    
    _nickname = model.fUser.user_nickname;
    
    CGSize nameSize = [_nickname sizeWithAttributes:@{NSFontAttributeName:NICKNAME_FONT}];
    
    CGFloat nicknameX = CGRectGetMaxX(_qyParm_avatarLayout) + kScaleWidth(4);
    CGFloat nicknameY = avatarY;
    CGFloat nicknameW = nameSize.width;
    CGFloat nicknameH = nameSize.height;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    CGFloat qyParm_defaultY = nicknameH + kScaleWidth(5);
    
    if (model.user_radio_guard_top_flg.isNotBlank && model.user_radio_guard_top_flg != nil) {
        
        CGFloat medalIconW = kScaleWidth(24);
        CGFloat medalIconH = kScaleWidth(24);
        CGFloat medalIconX = qyParm_templeX;
        CGFloat medalIconY = qyParm_defaultY ;
        _qyParm_medalIconLayout = CGRectMake(medalIconX, medalIconY, medalIconW, medalIconH);
        
        qyParm_templeX = CGRectGetMaxX(_qyParm_medalIconLayout) + kScaleWidth(4);
    }
    
    if ([model.user_role_flg qyFunc_returnUserRole].isNotBlank) {
        CGFloat roleX = qyParm_templeX;
        CGFloat roleH = kUSERROLEICONHEIGHT;
        CGFloat roleY = qyParm_defaultY ;
        CGFloat roleW = kUSERROLEICONWIDTH;
        _qyParm_roleLayout = CGRectMake(roleX, roleY, roleW, roleH);
        
        qyParm_templeX = CGRectGetMaxX(_qyParm_roleLayout) + kScaleWidth(4);
        
    }
    
    
    if ([model.fUser.user_show_new isEqualToString:@"Y"]) {




        
        
        CGFloat newIconH = kNEWUSERICONHEIGHT;
        CGFloat newIconX = qyParm_templeX;
        CGFloat newIconY = qyParm_defaultY ;
        CGFloat newIconW = kNEWUSERICONWIDTH;
        _qyParm_newIconLayout = CGRectMake(newIconX, newIconY, newIconW, newIconH);
        
        
        qyParm_templeX = CGRectGetMaxX(_qyParm_newIconLayout) + kScaleWidth(4);
    }
    
    CGFloat liangW = kNUMBERICONWIDTH;
    CGFloat liangH = kNUMBERICONHEIGHT;
    CGFloat liangX = qyParm_templeX;
    CGFloat liangY = qyParm_defaultY ;
    if (model.fUser.user_number.length > 7) {
        liangW = 0;
        liangH = 0;
    }
    
    
    _qyParm_lHLayout = CGRectMake(liangX, liangY, liangW, liangH);
    
    qyParm_templeX = CGRectGetMaxX(_qyParm_lHLayout) + kScaleWidth(4);
    
    CGFloat jwW = kKnighthoodICONWIDTH;
    CGFloat jwH = kKnighthoodICONHEIGHT;
    CGFloat jwX = qyParm_templeX;
    CGFloat jwY = qyParm_defaultY;
    
    if (!model.fUser.user_nobility_source.isNotBlank) {
        jwW = 0;
        jwH = 0;
    }
    
    _qyParm_jwLayout = CGRectMake(jwX, jwY, jwW, jwH);
    
    qyParm_templeX = CGRectGetMaxX(_qyParm_jwLayout) + kScaleWidth(4);
    
    CGFloat levelW = kNEWUSERICONWIDTH;
    CGFloat levelH = kNEWUSERICONHEIGHT;
    CGFloat levelX = qyParm_templeX;
    CGFloat levelY = qyParm_defaultY;
    _qyParm_levelLayout = CGRectMake(levelX, levelY, levelW, levelH);
    
    qyParm_templeX = CGRectGetMaxX(_qyParm_levelLayout) + kScaleWidth(4);
    
    CGFloat mlW = kNEWUSERICONWIDTH;
    CGFloat mlH = kNEWUSERICONHEIGHT;
    CGFloat mlX = qyParm_templeX;
    CGFloat mlY = qyParm_defaultY;
    _qyParm_mlLayout = CGRectMake(mlX, mlY, mlW, mlH);
    
    qyParm_templeX = CGRectGetMaxX(_qyParm_mlLayout) + kScaleWidth(4);
    
    
    self.content = model.content;
    NSMutableAttributedString *attributed = [self.content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(12) scale:2].mutableCopy;
    attributed.yy_font = kGlobelRegularFont(12);
    attributed.yy_color = kColor(0xffffff);
    if (model.color_word.isNotBlank) {
        NSRange rang = [model.content rangeOfString:model.color_word];
        [attributed yy_setColor:[UIColor colorWithHexString:model.word_color] range:rang];
    }
    if (model.isFullRedBag) {
        NSMutableAttributedString *string = [NSMutableAttributedString new];
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("room_msg_cell_red_bag_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(10), kScaleWidth(14)) alignToFont:kGlobelRegularFont(12) alignment:YYTextVerticalAlignmentCenter];

        [string appendAttributedString:attachText]; 
        [string appendAttributedString:[[NSAttributedString alloc] initWithString:[NSString stringWithFormat:@" %@ 在 %@ 发送了一个",
                                                                                   model.fUser.user_nickname,
                                                                                   model.room_name]]];
        string.yy_font = kGlobelRegularFont(12);
        string.yy_color = kColor(0xffffff);
        [string appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@" 全服红包 " color:kColor(0xFFB440) font:kGlobelRegularFont(12)]];
        
        if (model.start_time.integerValue == 0) {
            [string appendAttributedString:[[NSAttributedString alloc] initWithString:[NSString stringWithFormat:@"已开抢"]  attributes:@{NSForegroundColorAttributeName : kColor(0xffffff),
                                                                                        NSFontAttributeName :  kGlobelRegularFont(12)}]];
        }else{
            [string appendAttributedString:[[NSAttributedString alloc] initWithString:[NSString stringWithFormat:@"将在%zd分钟后开抢", model.start_time.integerValue / 60]
                                                                           attributes:@{NSForegroundColorAttributeName : kColor(0xffffff),
                                                                                        NSFontAttributeName :  kGlobelRegularFont(12)}]];
        }
        [string yy_setTextHighlightRange:NSMakeRange(0, string.length)
                                   color:nil
                         backgroundColor:nil 
                               tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] 
                                                              inviteUserId:@"" 
                                                                   room_id:model.room_id
                                                             room_password:@""
                                                              qySucHandler:nil];
        }];
        attributed = string;
    }
    
    if (model.welcomeUserId.isNotBlank && model.welcomeUserId.intValue != 0) {
        [attributed yy_setTextHighlightRange:NSMakeRange(3, model.welcomeUserName.length+1) color:kBlueColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = model.welcomeUserId;



            [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
        }];
    }
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(maxWidth, 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    _qyParm_contentTextLayout = attributedLayout;
    
    CGFloat contentLabelX;
    CGFloat contentLabelY;
    if (model.fUser.user_bubble_source.isNotBlank) {
        contentLabelX = PADDING_WIDTH + kScaleWidth(5);
        contentLabelY = PADDING_HEIGHT + kScaleWidth(4);
    }else{
        contentLabelX = PADDING_WIDTH;
        contentLabelY = PADDING_HEIGHT;
    }
    CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
    CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
    _qyParm_contentLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);

    CGFloat containerX = avatarX;
    CGFloat containerY = CGRectGetMaxY(_qyParm_levelLayout) + kScaleWidth(5);
    CGFloat containerW;
    CGFloat containerH;
    if (model.fUser.user_bubble_source.isNotBlank) {
        containerW = CGRectGetMaxX(_qyParm_contentLayout) + PADDING_WIDTH + kScaleWidth(5);
        containerH = CGRectGetMaxY(_qyParm_contentLayout) + PADDING_HEIGHT + kScaleWidth(4);
    }else{
        containerW = CGRectGetMaxX(_qyParm_contentLayout) + PADDING_WIDTH;
        containerH = CGRectGetMaxY(_qyParm_contentLayout) + PADDING_HEIGHT;
    }

    if (model.isInviteOnSeat) {
        _qyParm_bubbleLayout = CGRectMake(avatarX, avatarY, kScaleWidth(280), kScaleWidth(50));
    }else if (self.qyParm_isRedBag) {
        _qyParm_bubbleLayout = CGRectMake(containerX, containerY, kScaleWidth(170), kScaleWidth(46));
    }else{
        _qyParm_bubbleLayout = CGRectMake(containerX, containerY, containerW, containerH);
    }
    
    _cellHeight = CGRectGetMaxY(_qyParm_bubbleLayout) + MORE_HEIGHT;
}

@end

