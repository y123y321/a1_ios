
#import "QYCLA_CharmLevelStatementExperienceView.h"

@interface YZECharmLevelStatementExperienceCell : YZELevelStatementBaseExperienceCell

@end

@implementation YZECharmLevelStatementExperienceCell

- (void)qyFunc_setCellDataWithModel:(YZEConfigColorModel *)model {
    [super qyFunc_setCellDataWithModel:model];
    
    self.qyParm_levelImageView.image = [QYCLA_Image qyFunc_imageNamed:[model.level qyFunc_returnCharmLevelImageName]];
    
}

@end

static NSString * const reuseId = @"YZECharmLevelStatementExperienceCell";
@implementation QYCLA_CharmLevelStatementExperienceView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.line.backgroundColor = kColor(0xF33D60).CGColor;
    self.titleLabel.textColor =  kTitleColor222;
    
    [self.collectionView registerClass:[YZECharmLevelStatementExperienceCell class] forCellWithReuseIdentifier:reuseId];
    
    self.dataSourceArray = [QYCLA_UserDefaults qyFunc_getConfigModel].charm_level_config;
    
    self.collectionView.scrollEnabled = false;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZECharmLevelStatementExperienceCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    cell.qyParm_experienceLabel.textColor = kPinkColor;
    
    return cell;
}

@end

