
#import "QYCLA_SwitchBaseLayout.h"

@implementation QYCLA_SwitchBaseLayout
@synthesize qyParm_titleLayout = _qyParm_titleLayout;
@synthesize qyParm_detailLayout = _qyParm_detailLayout;


- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    [super qyFunc_setLayoutWithModel:qyParm_baseModel];

    CGSize qyParm_titleSize = [qyParm_baseModel.title qyFunc_sizeWithFont:kGlobelRegularFont(14)];
    
    
    self.qyParm_detailSize = [qyParm_baseModel.detail qyFunc_sizeWithFont:kGlobelRegularFont(12)];
    
    CGFloat margin = kScaleWidth(13);
    
    CGFloat totalHeight = 0;
    if (qyParm_baseModel.title.isNotBlank && qyParm_baseModel.detail.isNotBlank) {
        totalHeight = qyParm_titleSize.height + self.qyParm_detailSize.height + margin;
    } else if (qyParm_baseModel.title.isNotBlank && !qyParm_baseModel.detail.isNotBlank) {
        totalHeight = qyParm_titleSize.height;
    } else if (!qyParm_baseModel.title.isNotBlank && qyParm_baseModel.detail.isNotBlank) {
        totalHeight = self.qyParm_detailSize.height;
    }
   
    CGFloat templeY = (self.cellHeight - totalHeight) * 0.5;
    if (qyParm_baseModel.title.isNotBlank) {

        
        CGFloat titleX = kMargin16;
        CGFloat titleW = qyParm_titleSize.width;
        CGFloat qyParm_titleH = qyParm_titleSize.height;
        CGFloat titleY = templeY;
        _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
        
        templeY = CGRectGetMaxY(_qyParm_titleLayout) + margin;
    } else {
        _qyParm_titleLayout = CGRectZero;
    }
    
    
    if (qyParm_baseModel.detail.isNotBlank) {

        CGFloat detailW = self.qyParm_detailSize.width;
        CGFloat detailH = self.qyParm_detailSize.height;
        CGFloat detailX = kMargin16;
        CGFloat detailY = templeY;
        _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, detailH);
    } else {
        _qyParm_detailLayout = CGRectZero;
    }
    
    
    CGFloat switchW = 51;
    CGFloat switchH = 31;
    CGFloat switchX = CELL_WIDTH - kMargin16 - switchW;
    CGFloat switchY = (self.cellHeight - switchH) * 0.5;
    _qyParm_switchLayout = CGRectMake(switchX, switchY, switchW, switchH);
    
    
}

@end
