
#import "QYCLA_InviteFriendLayout.h"

@implementation QYCLA_InviteFriendLayout

- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    
    
    CGFloat inviteButtonW = kScaleWidth(68);
    CGFloat inviteButtonH = kScaleWidth(25);
    CGFloat inviteButtonX = kWidth - inviteButtonW - kMargin16;
    CGFloat inviteButtonY = (CELL_HEIGHT - inviteButtonH) * 0.5;
    _qyParm_inviteButtonLayout = CGRectMake(inviteButtonX, inviteButtonY, inviteButtonW, inviteButtonH);
}

@end
