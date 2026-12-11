
#import "QYCLA_StatusBaseLayout.h"

@implementation QYCLA_StatusBaseLayout

@synthesize qyParm_detailLayout = _qyParm_detailLayout;

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    [super qyFunc_setLayoutWithModel:qyParm_baseModel];

    
    CGFloat templeDetail = CELL_WIDTH;
    if (qyParm_baseModel.showArrow == YES) {
        templeDetail = CELL_WIDTH - kScaleWidth(39);
    }
    
    
    CGFloat detailY = 0;
    CGFloat detailX = kScaleWidth(92);
    CGFloat detailW = templeDetail - detailX - kMargin15;
    CGFloat detailH = self.cellHeight;
    _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, detailH);
    
}

@end
