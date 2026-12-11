
#import "QYCLA_UserRoomLayout.h"

@implementation QYCLA_UserRoomLayout

- (void)qyFunc_layoutWithModel:(QYCLA_HomeCategoryModel *)model {
    self.model = model;
    
    
    _roomName = model.room_name;
    
   
    
    _qyParm_roomNumber = [NSString stringWithFormat:@"ID：%@", model.room_number];
    _qyParm_roomStatusImageName = kHMD("collection_room_open");







    
    
    CGFloat roomCoverW = kScaleWidth(60);
    CGFloat roomCoverH = kScaleWidth(60);
    CGFloat roomCoverX = kScaleWidth(28);
    CGFloat roomCoverY = (CELL_HEIGHT - roomCoverH) * 0.5;
    _roomCoverLayout = CGRectMake(roomCoverX, roomCoverY, roomCoverW, roomCoverH);
    
    
    CGFloat roomNameX = CGRectGetMaxX(_roomCoverLayout) + kMargin15;
    CGFloat roomNameY = CELL_HEIGHT * 0.25;
    CGFloat roomNameW = [_roomName qyFunc_sizeWithFont:kGlobelRegularFont(14)].width;
    CGFloat roomNameW2 = kWidth * 0.5 - kScaleWidth(10);
    CGFloat roomNameH = kScaleWidth(18);
    _roomNameLayout = CGRectMake(roomNameX, roomNameY, MIN(roomNameW, roomNameW2), roomNameH);
    
    
    _qyParm_roomTypeViewLayout = CGRectMake(CGRectGetMaxX(_roomNameLayout)+5, roomNameY+kScaleWidth(1.5), [model.room_category isEqualToString:qyParm_MCORoomTagLive]?kScaleWidth(48):kScaleWidth(58), kScaleWidth(15));

    
    CGFloat userTypeH = kUSERROLEICONHEIGHT;
    CGFloat userTypeY = CGRectGetMaxY(_roomNameLayout) + kScaleWidth(13);
    
    CGFloat qyParm_templeX = roomNameX;
    
    if (model.category_bg.isNotBlank) {
        qyParm_templeX += kScaleWidth(42);
    }

    
    if ([model.user_role_flg qyFunc_returnUserRole].isNotBlank) {
        CGFloat userTypeX = qyParm_templeX;
        CGFloat userTypeW = kUSERROLEICONWIDTH;
        _qyParm_userTypeLayout = CGRectMake(userTypeX, userTypeY, userTypeW, userTypeH);
        
        qyParm_templeX = CGRectGetMaxX(_qyParm_userTypeLayout) + kScaleWidth(10);
    } else {
        _qyParm_userTypeLayout = CGRectZero;
    }

    
    
    
    if ([model.room_number qyFunc_isSpecialNumber]) {
        
        CGFloat numberIconW = kNUMBERICONWIDTH;
        CGFloat numberIconH = kNUMBERICONHEIGHT;
        CGFloat numberIconX = qyParm_templeX;
        CGFloat numberIconY = userTypeY + (userTypeH - numberIconH) * 0.5;
        _numberIconLayout = CGRectMake(numberIconX, numberIconY, numberIconW, numberIconH);
        
        qyParm_templeX = CGRectGetMaxX(_numberIconLayout) + kScaleWidth(9);
    }
    
    CGFloat roomNumberX = qyParm_templeX;
    CGFloat roomNumberY = userTypeY;
    CGFloat roomNumberW = [_qyParm_roomNumber qyFunc_sizeWithFont:kGlobelMediumFont(12)].width;
    CGFloat roomNumberH = userTypeH;
    _qyParm_roomNumberLayout = CGRectMake(roomNumberX, roomNumberY, roomNumberW, roomNumberH);
    
    
    CGFloat roomStatusW = kScaleWidth(35);
    CGFloat roomStatusH = kScaleWidth(35);
    CGFloat roomStatusX = CELL_WIDTH - roomStatusW - kMargin15;
    CGFloat roomStatusY = (CELL_HEIGHT - roomStatusH) * 0.5;
    _qyParm_roomStatusLayout = CGRectMake(roomStatusX, roomStatusY, roomStatusW, roomStatusH);
    
    CGFloat roomLockW = kScaleWidth(9);
    CGFloat roomLockH = kScaleWidth(12);
    CGFloat roomLockX = CGRectGetMaxX(_qyParm_roomStatusLayout) - roomLockW - kScaleWidth(5);
    CGFloat roomLockY = CGRectGetMaxY(_qyParm_roomStatusLayout) - roomLockH;
    _qyParm_roomLockLayout = _roomCoverLayout;
}
@end
