#define EXPERIENCE_VIEW_TITLE_HEIGHT kScaleWidth(43)
#define ITEM_HEIGHT  kScaleWidth(34)
#define LINE_SPACE   kScaleWidth(24)
#define MAX_COLUMN_COUNT  5
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZELevelStatementBaseExperienceCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_levelImageView;

- (void)qyFunc_setCellDataWithModel:(YZEConfigColorModel *)model;

@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, weak) UILabel *qyParm_experienceLabel;

@end

@interface QYCLA_LevelStatementBaseExperienceView : UIView<UICollectionViewDataSource>

@property (nonatomic, weak) CALayer *line;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIImageView *titleImageView;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *dataSourceArray;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END

 








