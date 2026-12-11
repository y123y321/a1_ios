
#import "QYCLA_PrivateChatListBaseLayout.h"
#import "QYCLA_PrivateChatListBaseModel.h"
@implementation QYCLA_PrivateChatListBaseLayout

- (UIColor *)nicknameNormalColor {
    if (!_nicknameNormalColor) {
        _nicknameNormalColor = kTitleColor222;
    }
    return _nicknameNormalColor;
}

- (void)qyFunc_layoutWithModel:(QYCLA_PrivateChatListBaseModel *)model {
    self.qyParm_baseModel = model;
    
    _nickname = model.user_nickname;
    _content = model.content;
    
    NSInteger count = [model.unread integerValue];
    if (count > 99) {
        _qyParm_unread = @"99+";

    } else {
        _qyParm_unread = model.unread;
    }


    CGFloat avatarW = kScaleWidth(50);
    CGFloat avatarH = kScaleWidth(50);
    CGFloat avatarX = kScaleWidth(16);
    CGFloat avatarY = (YZE_CELL_HEIGHT - avatarW) * 0.5;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat nicknameH = kScaleWidth(20);
    CGFloat qyParm_contentH = kScaleWidth(17);
    CGFloat margin = kScaleWidth(8);
    
    
    CGFloat timeW = kScaleWidth(100);
    CGFloat timeX = YZE_CELL_WIDTH - timeW - kScaleWidth(15);
  
    UIFont *nicknameFont = kGlobelSemiboldFont(15);
    
    NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] init];
    
    if ([model.user_show_new isEqualToString:@"Y"]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:model.user_agent_category] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nickname appendAttributedString:attachText];
        
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
        [nickname appendAttributedString:blank];
    }
    
    if (_nickname.isNotBlank) {
        
        NSMutableAttributedString *nick = [[NSMutableAttributedString alloc] initWithString:_nickname];
        nick.yy_font = nicknameFont;
        if ([model.is_last_month_super_user isEqualToString:@"Y"]) {
            nick.yy_color = kColor(0xE20900);
        }else{
            nick.yy_color = self.nicknameNormalColor;
        }
        
        [nickname appendAttributedString:nick];
        
    }
    
    
    if ([model.user_group_flg isEqualToString:@"S"]) {
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
        [nickname appendAttributedString:blank];
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:kIMAGEMake(kHMD("icon_room_official"))  contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kUSERROLEICONWIDTH, kUSERROLEICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nickname appendAttributedString:attachText];
    }

    
    CGFloat nicknameX = CGRectGetMaxX(_qyParm_avatarLayout) + kScaleWidth(16);
    
    CGFloat maxWidth = timeX - nicknameX - kScaleWidth(15);
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(maxWidth, MAXFLOAT) insets:UIEdgeInsetsMake(0, 0, 0, 0)];
    qyParm_container.maximumNumberOfRows = 1;
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:qyParm_container text:nickname];
    
    _qyParm_nicknameTextLayout = layout;
    
    
    CGFloat nicknameY = (YZE_CELL_HEIGHT - (nicknameH + qyParm_contentH + margin)) * 0.5;
    CGFloat nicknameW = _qyParm_nicknameTextLayout.textBoundingSize.width;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    

    CGFloat contentX = nicknameX;
    CGFloat contentY = CGRectGetMaxY(_qyParm_nicknameLayout) + margin;
    CGFloat qyParm_contentW = maxWidth;
    _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);
    
    
    CGFloat timeH = qyParm_contentH;
    CGFloat timeY = nicknameY + (nicknameH - timeH) * 0.5;
    _qyParm_timeLayout = CGRectMake(timeX, timeY, timeW, timeH);
    
    CGFloat unreadH = kScaleWidth(15);
    
    CGFloat unreadY = contentY + (qyParm_contentH - unreadH) * 0.5;
    CGFloat unreadW = unreadH;
    
    if (count > 10) {
        unreadW = [_qyParm_unread qyFunc_sizeWithFont:kGlobelRegularFont(10)].width + kScaleWidth(10);
    }
    CGFloat unreadX = YZE_CELL_WIDTH - unreadW - kScaleWidth(15);

    _qyParm_unreadLayout = CGRectMake(unreadX, unreadY, unreadW, unreadH);
    
    
}

@end
