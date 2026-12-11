
#import "QYCLA_AvatarBaseLayout.h"

@implementation QYCLA_AvatarBaseLayout


@synthesize qyParm_detailLayout = _qyParm_detailLayout;


- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {

    [super qyFunc_setLayoutWithModel:qyParm_baseModel];

    CGFloat avatarW = kScaleWidth(37);
    CGFloat avatarH = kScaleWidth(37);
    CGFloat avatarX = CELL_WIDTH - avatarW - kScaleWidth(39);
    CGFloat avatarY = (self.cellHeight - avatarH) * 0.5;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    

    
    CGFloat detailW = self.qyParm_detailSize.width;
    CGFloat detailH = self.cellHeight;
    CGFloat detailX = CGRectGetMinX(_qyParm_avatarLayout) - kMargin15;
    CGFloat detailY = 0;
    _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, detailH);
}

@end
