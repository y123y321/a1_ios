
#import "QYCLA_VoiceRoomFollowRoomLayout.h"

@implementation QYCLA_VoiceRoomFollowRoomLayout
@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model {
    [super qyFunc_layoutWithModel:model];
    
    CGFloat followImageX = kMargin15;
    CGFloat followImageY = 0;
    CGFloat followImageW = kScaleWidth(219);
    CGFloat followImageH = kScaleWidth(125);
    _qyParm_followImageLayout = CGRectMake(followImageX, followImageY, followImageW, followImageH);
    
    CGFloat followButtonW = kScaleWidth(78);
    CGFloat followButtonH = kScaleWidth(27);
    CGFloat followButtonX = followImageX + (followImageW - followButtonW) * 0.5;
    CGFloat followButtonY = followImageY + (followImageH - followButtonH - kScaleWidth(10));
    _qyParm_followButtonLayout = CGRectMake(followButtonX, followButtonY, followButtonW, followButtonH);
    
    _cellHeight = CGRectGetMaxY(_qyParm_followImageLayout) + MORE_HEIGHT;
}

@end
