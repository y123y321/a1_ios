
#import "QYCLA_SettingBaseLayout.h"
#import "QYCLA_AvatarBaseModel.h"
#import "QYCLA_IconBaseModel.h"
#import "QYCLA_SwitchBaseModel.h"
#import "QYCLA_AlbumModel.h"
@implementation QYCLA_SettingBaseLayout

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    
    self.qyParm_baseModel = qyParm_baseModel;
 
    
   
    if ([qyParm_baseModel isKindOfClass:[QYCLA_AvatarBaseModel class]]) {
         _cellHeight = kScaleWidth(65);
    } else if ([qyParm_baseModel isKindOfClass:[QYCLA_IconBaseModel class]]) {
        _cellHeight = kScaleWidth(44);
    } else if ([qyParm_baseModel isKindOfClass:[QYCLA_SwitchBaseModel class]]) {
        
        if (qyParm_baseModel.title.isNotBlank && qyParm_baseModel.detail.isNotBlank) {
            _cellHeight = kScaleWidth(70);
        } else {
            _cellHeight = kScaleWidth(49);
        }
    } else if ([qyParm_baseModel isKindOfClass:[QYCLA_AlbumModel class]]) {
        _cellHeight = kScaleWidth(148);
    } else {
        _cellHeight = kScaleWidth(49);
    }

    if (qyParm_baseModel.title.isNotBlank) {
        self.qyParm_titleSize = [qyParm_baseModel.title qyFunc_sizeWithFont:kGlobelMediumFont(14)];
        
        CGFloat titleX = kMargin16;
        CGFloat titleW = self.qyParm_titleSize.width;
        CGFloat qyParm_titleH = _cellHeight;
        CGFloat titleY = 0;
        _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    } else {
        _qyParm_titleLayout = CGRectZero;
        self.qyParm_titleSize = CGSizeZero;
    }
    
    CGFloat templeDetail = CELL_WIDTH;
    
    if (qyParm_baseModel.showArrow == YES) {
        CGFloat arrowW = kScaleWidth(9);
        CGFloat arrowH = kScaleWidth(9);
        CGFloat arrowX = CELL_WIDTH - arrowW - kScaleWidth(16);
        CGFloat arrowY = (_cellHeight - arrowH) * 0.5;
        _qyParm_arrowLayout = CGRectMake(arrowX, arrowY, arrowW, arrowH);
        
        templeDetail = CGRectGetMinX(_qyParm_arrowLayout);
        
    } else {
        _qyParm_arrowLayout = CGRectZero;
    }
    
    
    if (qyParm_baseModel.detail.isNotBlank) {
        
        self.qyParm_detailSize = [qyParm_baseModel.detail qyFunc_sizeWithFont:kGlobelMediumFont(12)];
        
        CGFloat detailW = self.qyParm_detailSize.width;
        CGFloat detailH = _cellHeight;
        CGFloat detailX = templeDetail - detailW - kMargin15;
        CGFloat detailY = 0;
        _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, detailH);
    } else {
        _qyParm_detailLayout = CGRectZero;
        self.qyParm_detailSize = CGSizeZero;
    }
    
    
    
}


@end
