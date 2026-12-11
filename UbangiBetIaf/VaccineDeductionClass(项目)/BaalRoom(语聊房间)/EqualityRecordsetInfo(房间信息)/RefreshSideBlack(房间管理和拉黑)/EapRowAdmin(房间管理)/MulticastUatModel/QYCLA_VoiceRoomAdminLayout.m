
#import "QYCLA_VoiceRoomAdminLayout.h"

@implementation QYCLA_VoiceRoomAdminLayout


- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    
    
    CGFloat setAdminW = kScaleWidth(68);
    CGFloat setAdminH = kScaleWidth(25);
    CGFloat setAdminX = CELL_WIDTH - setAdminW - kMargin16;
    CGFloat setAdminY = (CELL_HEIGHT - setAdminH) * 0.5;
    _setAdminLayout = CGRectMake(setAdminX, setAdminY, setAdminW, setAdminH);
    
}

@end
