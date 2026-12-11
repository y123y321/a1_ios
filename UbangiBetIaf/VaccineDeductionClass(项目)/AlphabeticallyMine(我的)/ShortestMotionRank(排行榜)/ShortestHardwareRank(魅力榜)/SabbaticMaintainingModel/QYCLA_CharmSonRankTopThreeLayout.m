
#import "QYCLA_CharmSonRankTopThreeLayout.h"

@implementation QYCLA_CharmSonRankTopThreeLayout

@synthesize qyParm_typeLayout = _qyParm_typeLayout;
@synthesize qyParm_rankLabelLayout = _qyParm_rankLabelLayout;

- (void)qyFunc_layoutWithModel:(QYCLA_SonRankModel *)qyParm_rankModel {
    [super qyFunc_layoutWithModel:qyParm_rankModel];
    self.model = (QYCLA_SonRankModel *)qyParm_rankModel;
    
    if(!qyParm_rankModel.room_id.isNotBlank){
        if(qyParm_rankModel.last_rank_score - [qyParm_rankModel.rank_score integerValue] >= 0){
            _qyParm_charm = [NSString stringWithFormat:@"距前1名%ld", qyParm_rankModel.last_rank_score - [qyParm_rankModel.rank_score integerValue]];
        }else{
            _qyParm_charm = @"";
        }
    }else{
        _qyParm_charm = qyParm_rankModel.rank_score;
    }
    
    
    CGSize charmSize = [_qyParm_charm qyFunc_sizeWithFont:kGlobelMediumFont(11)];
    
    CGFloat typeW = kScaleWidth(12);
    CGFloat rankLabelW = charmSize.width;
    
    CGFloat margin = kScaleWidth(4);
    CGFloat totalWidth = rankLabelW + margin + typeW;
    
    CGFloat typeX = 0;
    
    if (qyParm_rankModel.rankIndex == 1) {
        typeX = (TOP_ONE_WIDTH - totalWidth) * 0.5;
    } else if (qyParm_rankModel.rankIndex == 2) {
        typeX = (TOP_TWO_WIDTH - totalWidth) * 0.5;
    } else if (qyParm_rankModel.rankIndex == 3) {
        typeX = (TOP_THREE_WIDTH - totalWidth) * 0.5;
    }
    
    CGFloat typeY = CGRectGetMaxY(self.qyParm_nicknameLayout) + kScaleWidth(16);
    
    CGFloat typeH = kScaleWidth(12);
    _qyParm_typeLayout = CGRectMake(typeX, typeY, typeW, typeH);
    
    CGFloat rankLabelX = CGRectGetMaxX(_qyParm_typeLayout) + margin;
    CGFloat rankLabelY = typeY;
    
    CGFloat rankLabelH = typeH;
    _qyParm_rankLabelLayout = CGRectMake(rankLabelX, rankLabelY, rankLabelW, rankLabelH);
    
    
}

@end
