
#import "QYCLA_SonRankTopThreeLayout.h"

@implementation QYCLA_SonRankTopThreeLayout

- (void)qyFunc_layoutWithModel:(QYCLA_SonRankModel *)qyParm_rankModel {
    
    _model = qyParm_rankModel;
    _qyParm_rankImageName = [NSString stringWithFormat:kHMD("rank_list_%ld"), qyParm_rankModel.rankIndex];
    _qyParm_numImageName = [NSString stringWithFormat:kHMD("rank_icon_%ld"), qyParm_rankModel.rankIndex];
    _qyParm_topImageName = [NSString stringWithFormat:kHMD("rank_avatar_%ld"), qyParm_rankModel.rankIndex];
   
    
    CGFloat rankImageW = 0;
    CGFloat rankImageH = kScaleWidth(165);
    CGFloat rankImageX = 0;
    CGFloat rankImageY = kScaleWidth(25);
   
    CGFloat avatarW = kScaleWidth(68);
    CGFloat avatarH = kScaleWidth(68);
    CGFloat avatarX = 0;
    CGFloat avatarY = 0;
    

    if (qyParm_rankModel.rankIndex == 1) {
        
        rankImageW = kScaleWidth(114);
        rankImageX = (TOP_ONE_WIDTH - rankImageW) * 0.5;
    } else if (qyParm_rankModel.rankIndex == 2) {
        
        rankImageW = kScaleWidth(112);
        rankImageX = (TOP_TWO_WIDTH - rankImageW) * 0.5;
    } else if (qyParm_rankModel.rankIndex == 3) {
       
        rankImageW = kScaleWidth(112);
        rankImageX = (TOP_THREE_WIDTH - rankImageW) * 0.5;
    }
    
    avatarY = rankImageY + kScaleWidth(12);
    avatarX = rankImageX + (rankImageW - avatarW) * 0.5;
    
    _qyParm_rankImageLayout = CGRectMake(rankImageX, rankImageY, rankImageW, rankImageH);
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat numW = kScaleWidth(28);
    CGFloat numH = kScaleWidth(28);
    CGFloat numX = avatarX + avatarW - numW + kScaleWidth(10);
    CGFloat numY = avatarY + avatarH - numH - kScaleWidth(1);
    _qyParm_numImageLayout = CGRectMake(numX, numY, numW, numH);
    
    CGFloat topAvatarW = kScaleWidth(28);
    CGFloat topAvatarH = kScaleWidth(28);
    CGFloat topAvatarX = avatarX  - kScaleWidth(9);
    CGFloat topAvatarY = avatarY  - kScaleWidth(12);
    _qyParm_topAvatarImageLayout = CGRectMake(topAvatarX, topAvatarY, topAvatarW, topAvatarH);
    
    CGFloat nicknameX = rankImageX;
    CGFloat nicknameY = CGRectGetMaxY(_qyParm_avatarLayout) +kScaleWidth(8);
    CGFloat nicknameW = rankImageW;
    CGFloat nicknameH = kScaleWidth(28);
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
}

@end
