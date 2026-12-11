
#import "QYCLA_VoiceRoomBlackLayout.h"

@implementation QYCLA_VoiceRoomBlackLayout


- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    
    
    CGFloat setBlackW = kScaleWidth(68);
    CGFloat setBlackH = kScaleWidth(25);
    CGFloat setBlackX = CELL_WIDTH - setBlackW - kMargin16;
    CGFloat setBlackY = (CELL_HEIGHT - setBlackH) * 0.5;
    _setBlackLayout = CGRectMake(setBlackX, setBlackY, setBlackW, setBlackH);
    
}

@end
