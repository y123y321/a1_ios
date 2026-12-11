
#import "QYCLA_SearchUserLayout.h"

@implementation QYCLA_SearchUserLayout

@synthesize qyParm_nicknameLayout = _qyParm_nicknameLayout;
@synthesize qyParm_sexLayout = _qyParm_sexLayout;
@synthesize qyParm_richLayout = _qyParm_richLayout;
@synthesize qyParm_charmLayout = _qyParm_charmLayout;
@synthesize qyParm_userTypeLayout = _qyParm_userTypeLayout;

- (void)qyFunc_layoutWithModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    [super qyFunc_layoutWithModel:qyParm_baseModel];
    
    CGFloat avatarW = kScaleWidth(48);
    CGFloat avatarH = kScaleWidth(48);
    CGFloat avatarX = kScaleWidth(32);
    CGFloat avatarY = (kScaleWidth(96) - avatarH) * 0.5;
    self.qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat nicknameX = CGRectGetMaxX(self.qyParm_avatarLayout) + kScaleWidth(23);
    
    CGFloat nicknameMaxWidth = CELL_WIDTH - nicknameX - kMargin15*2;
    
    CGSize nicknameSize = [self.nickname qyFunc_sizeWithFont:kGlobelMediumFont(14) maxW:nicknameMaxWidth];
    
    CGFloat nicknameY = CGRectGetMinY(self.qyParm_avatarLayout) + kScaleWidth(3);
    CGFloat nicknameW = nicknameSize.width;
    CGFloat nicknameH = kScaleWidth(17);
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);

    CGFloat sexH = kSEXICONHEIGHT;
    CGFloat sexX = kSEXANDAGEPADDING + CGRectGetMaxX(_qyParm_nicknameLayout);
    CGFloat sexY = nicknameY + (nicknameH - sexH) * 0.5;
    CGFloat sexW = kSEXICONWIDTH;
    _qyParm_sexLayout = CGRectMake(sexX, sexY, sexW, sexH);
        
        
    
    CGFloat richW = kLEVELICONWIDTH;
    CGFloat richH = kLEVELICONHEIGHT;
    CGFloat richX = CGRectGetMaxX(_qyParm_sexLayout) + kScaleWidth(6);
    CGFloat richY = nicknameY + (nicknameH - richH) * 0.5;
    _qyParm_richLayout = CGRectMake(richX, richY, richW, richH);
    
    CGFloat charmX = CGRectGetMaxX(_qyParm_richLayout) + kScaleWidth(10);
    CGFloat charmY = richY;
    CGFloat charmW = richW;
    CGFloat charmH = richH;
    _qyParm_charmLayout = CGRectMake(charmX, charmY, charmW, charmH);
    
    
    _qyParm_idString = [NSString stringWithFormat:@"ID：%@", qyParm_baseModel.user_number];
    
    _qyParm_userTypeLayout = CGRectZero;
    float margin = [qyParm_baseModel.user_number qyFunc_isSpecialNumber] ? kNUMBERICONWIDTH + kScaleWidth(5) : 0;
    
    CGFloat idH = kScaleWidth(16);
    CGFloat idX = nicknameX + margin;
    CGFloat idY = CGRectGetMaxY(self.qyParm_avatarLayout) - idH - kScaleWidth(3);
    CGFloat idW = kScaleWidth(150);
    _qyParm_idLayout = CGRectMake(idX, idY, idW, idH);
    
}


@end
