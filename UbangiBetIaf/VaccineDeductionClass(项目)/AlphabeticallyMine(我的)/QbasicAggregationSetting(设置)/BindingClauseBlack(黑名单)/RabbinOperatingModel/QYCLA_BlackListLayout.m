
#import "QYCLA_BlackListLayout.h"

@implementation QYCLA_BlackListLayout

- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    
    
    CGFloat removeW = kScaleWidth(68);
    CGFloat removeH = kScaleWidth(25);
    CGFloat removeX = CELL_WIDTH - removeW - kMargin16;
    CGFloat removeY = (CELL_HEIGHT - removeH) * 0.5;
    _qyParm_removeLayout = CGRectMake(removeX, removeY, removeW, removeH);
    
}

@end
