
#import "QYCLA_AlbumLayout.h"

@implementation QYCLA_AlbumLayout
@synthesize qyParm_detailLayout = _qyParm_detailLayout;

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    [super qyFunc_setLayoutWithModel:qyParm_baseModel];

    CGFloat templeDetail = CELL_WIDTH;
    if (qyParm_baseModel.showArrow == YES) {
        templeDetail = CELL_WIDTH - kScaleWidth(39);
        templeDetail = CGRectGetMinX(self.qyParm_arrowLayout);
    }
    
    
    CGFloat detailY = 0;
    CGFloat detailH = self.cellHeight - detailY * 2;
    
    if (qyParm_baseModel.detail.isNotBlank) {
        
        self.qyParm_detailSize = [qyParm_baseModel.detail qyFunc_sizeWithFont:kGlobelMediumFont(12)];
        
        CGFloat detailW = self.qyParm_detailSize.width;
        CGFloat detailX = templeDetail - detailW - kMargin15;
        CGFloat detailY = 0;
        _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, detailH);
    } else {
        _qyParm_detailLayout = CGRectZero;
        self.qyParm_detailSize = CGSizeZero;
    }

        
    CGFloat albumH = detailH;
    CGFloat albumX = kScaleWidth(92);
    CGFloat albumY = detailY;
    CGFloat albumW = templeDetail - albumX;
    _qyParm_albumF = CGRectMake(albumX, albumY, albumW, albumH);
        
  
    
}
@end
