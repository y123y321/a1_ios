
#import "QYCLA_GuardRankLayout.h"

@implementation QYCLA_GuardRankLayout

- (void)qyFunc_layoutWithModel:(QYCLA_GuardRankModel *)model {
    self.model = model;
    
    CGFloat rankImageW = kScaleWidth(16.8);
    CGFloat rankImageH = kScaleWidth(20.3);
    CGFloat rankImageX = kScaleWidth(14.5);
    CGFloat rankImageY = (CELL_HEIGHT - rankImageW) * 0.5;
    _qyParm_rankImageLayout = CGRectMake(rankImageX, rankImageY, rankImageW, rankImageH);
    
    
    CGFloat rankLabelW = kScaleWidth(40);
    CGFloat rankLabelX = rankImageX + (rankImageW - rankLabelW) * 0.5;
    CGFloat rankLabelY = rankImageY;
    CGFloat rankLabelH = rankImageH;
    _qyParm_rankLabelLayout = CGRectMake(rankLabelX, rankLabelY, rankLabelW, rankLabelH);
    
    
    CGFloat avatarW = kScaleWidth(52);
    CGFloat avatarH = kScaleWidth(52);
    CGFloat avatarX = kScaleWidth(43);
    CGFloat avatarY = (CELL_HEIGHT - avatarH) * 0.5;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat nicknameH = kScaleWidth(16);
    CGFloat leftTimeH = kScaleWidth(14);
    CGFloat margin = kScaleWidth(15);
    
    CGFloat nicknameX = CGRectGetMaxX(_qyParm_avatarLayout) + kScaleWidth(17);
    CGFloat nicknameY = (CELL_HEIGHT - nicknameH - leftTimeH - margin) * 0.5;
    CGFloat nicknameW = kWidth - kScaleWidth(110) - nicknameX;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    CGFloat leftTimeX = nicknameX;
    CGFloat leftTimeY = CGRectGetMaxY(_qyParm_nicknameLayout) + margin;
    CGFloat leftTimeW = nicknameW;
    _qyParm_leftTimeLayout = CGRectMake(leftTimeX, leftTimeY, leftTimeW, leftTimeH);
    
    CGFloat qyParm_templeX = kWidth - rankImageX;
    
    CGFloat guardWidthHeight = kScaleWidth(39.4);
    
    if ([model.bronze_flg isEqualToString:@"Y"]) {




        
        CGFloat bronzeGuardW = guardWidthHeight;
        CGFloat bronzeGuardH = guardWidthHeight;
        CGFloat bronzeGuardX = qyParm_templeX - guardWidthHeight;
        CGFloat bronzeGuardY = (CELL_HEIGHT - guardWidthHeight) * 0.5;
        _qyParm_bronzeGuardLayout = CGRectMake(bronzeGuardX, bronzeGuardY, bronzeGuardW, bronzeGuardH);
        
        qyParm_templeX = CGRectGetMinX(_qyParm_bronzeGuardLayout) + kScaleWidth(13);
        
    }
    
    if ([model.silver_flg isEqualToString:@"Y"]) {




        
        
        CGFloat silverGuardW = guardWidthHeight;
        CGFloat silverGuardH = guardWidthHeight;
        CGFloat silverGuardX = qyParm_templeX - guardWidthHeight;
        CGFloat silverGuardY = (CELL_HEIGHT - guardWidthHeight) * 0.5;;
        _qyParm_silverGuardLayout = CGRectMake(silverGuardX, silverGuardY, silverGuardW, silverGuardH);
        
        qyParm_templeX = CGRectGetMinX(_qyParm_silverGuardLayout) + kScaleWidth(13);
        
    }
    
    if ([model.gold_flg isEqualToString:@"Y"]) {




        
        
        CGFloat goldGuardY = (CELL_HEIGHT - guardWidthHeight) * 0.5;;;
        CGFloat goldGuardW = guardWidthHeight;
        CGFloat goldGuardH = guardWidthHeight;
        CGFloat goldGuardX = qyParm_templeX - goldGuardW;
        _qyParm_goldGuardLayout = CGRectMake(goldGuardX, goldGuardY, goldGuardW, goldGuardH);
    }
    
    
}

@end
