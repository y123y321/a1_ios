
#import "QYCLA_IconBaseLayout.h"

@implementation QYCLA_IconBaseLayout

@synthesize qyParm_titleLayout = _qyParm_titleLayout;

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    [super qyFunc_setLayoutWithModel:qyParm_baseModel];
    
    CGFloat qyParm_templeX = kScaleWidth(16);
    
    if (qyParm_baseModel.imageName.length > 0) {

        CGFloat imageW = kScaleWidth(23);
        CGFloat imageH = kScaleWidth(23);
        CGFloat imageX = qyParm_templeX;
        CGFloat imageY = (self.cellHeight - imageH) * 0.5;
        _imageLayout = CGRectMake(imageX, imageY, imageW, imageH);

        qyParm_templeX = CGRectGetMaxX(_imageLayout) + kScaleWidth(15);

    } else {
        _imageLayout = CGRectZero;
    }
    
    
    if (qyParm_baseModel.title.isNotBlank) {
        CGSize qyParm_titleSize = [qyParm_baseModel.title qyFunc_sizeWithFont:kGlobelRegularFont(14)];
        
        CGFloat titleX = qyParm_templeX;
        CGFloat titleW = qyParm_titleSize.width;
        CGFloat qyParm_titleH = self.cellHeight;
        CGFloat titleY = 0;
        _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    } else {
        _qyParm_titleLayout = CGRectZero;
    }
    
    
}

@end
