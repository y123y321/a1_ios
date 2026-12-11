
#import "QYCLA_RichLevelStatementExperienceView.h"

@interface YZERichLevelStatementExperienceCell : YZELevelStatementBaseExperienceCell

@end

@implementation YZERichLevelStatementExperienceCell

- (void)qyFunc_setCellDataWithModel:(YZEConfigColorModel *)model {
    [super qyFunc_setCellDataWithModel:model];
    
    self.qyParm_levelImageView.image = [QYCLA_Image qyFunc_imageNamed:[model.level qyFunc_returnRichLevelImageName]];
    
}

@end

static NSString * const reuseId = @"YZERichLevelStatementExperienceCell";
@implementation QYCLA_RichLevelStatementExperienceView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.line.backgroundColor = kColor(0xFF8106).CGColor;
    self.line.hidden = true;
    self.titleLabel.textColor =  kTitleColor222;
    
    [self.collectionView registerClass:[YZERichLevelStatementExperienceCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView.scrollEnabled = false;
    self.dataSourceArray = [QYCLA_UserDefaults qyFunc_getConfigModel].rich_level_config;

}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZERichLevelStatementExperienceCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    cell.qyParm_experienceLabel.textColor = kColor(0xFF8F18);
    return cell;
}

@end

