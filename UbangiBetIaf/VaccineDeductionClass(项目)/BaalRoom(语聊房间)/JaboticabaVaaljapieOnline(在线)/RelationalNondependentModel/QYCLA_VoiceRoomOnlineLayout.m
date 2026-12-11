
#import "QYCLA_VoiceRoomOnlineLayout.h"

@implementation QYCLA_VoiceRoomOnlineLayout


- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    

    
    CGFloat moreW = kScaleWidth(44);
    CGFloat moreH = kScaleWidth(38);
    CGFloat moreX = CELL_WIDTH - moreW;
    CGFloat moreY = (CELL_HEIGHT - moreH) * 0.5;
    _qyParm_moreLayout = CGRectMake(moreX, moreY, moreW, moreH);
    
}

@end
