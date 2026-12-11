//
//  QYCLA_VoiceRoomGameLayout.m
//  QYPUCT
//
//  Created by panda on 2/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomGameLayout.h"

@implementation QYCLA_VoiceRoomGameLayout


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
    
    CGFloat contentLabelX = PADDING_WIDTH;
    CGFloat contentLabelY = PADDING_HEIGHT;
    CGFloat contentLabelW = kScaleWidth(49);
    CGFloat contentLabelH = kScaleWidth(49);
    if (model.isStop){
        if ([model.get_type isEqualToString:@"drawlot"]) {
            NSArray *array = [self.content componentsSeparatedByString:@","];
            contentLabelW = array.count * kScaleWidth(30) + (array.count-1) * kScaleWidth(4);
        }
    }else{
        if ([model.get_type isEqualToString:@"drawlot"]) {
            contentLabelW = kScaleWidth(29);
        }
    }
  
    _qyParm_contentLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    CGFloat containerX = avatarX;
    CGFloat containerY = CGRectGetMaxY(_qyParm_levelLayout) + kScaleWidth(5);
    CGFloat containerW = CGRectGetMaxX(_qyParm_contentLayout);
    CGFloat containerH = CGRectGetMaxY(_qyParm_contentLayout);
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

