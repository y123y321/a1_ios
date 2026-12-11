
#import "QYCLA_LevelStatementBaseExperienceView.h"

@interface YZELevelStatementBaseExperienceCell ()


@end

@implementation YZELevelStatementBaseExperienceCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_levelImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:qyParm_levelImageView];
        self.qyParm_levelImageView = qyParm_levelImageView;
        
        UILabel *qyParm_experienceLabel = [[UILabel alloc] init];
        qyParm_experienceLabel.textColor = kTitleColor222;
        qyParm_experienceLabel.font = kGlobelRegularFont(11);
        qyParm_experienceLabel.textAlignment = NSTextAlignmentCenter;
        [self.contentView addSubview:qyParm_experienceLabel];
        self.qyParm_experienceLabel = qyParm_experienceLabel;
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZEConfigColorModel *)model {
    self.qyParm_experienceLabel.text = model.exp;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat levelImageViewH = kLEVELICONHEIGHT;
    CGFloat experienceLabelH = kScaleWidth(11);
    CGFloat margin = kScaleWidth(9);
    
    CGFloat levelImageViewW = kLEVELICONWIDTH;
    CGFloat levelImageViewX = (self.width - levelImageViewW) * 0.5;
    CGFloat levelImageViewY = (self.height - (levelImageViewH + experienceLabelH + margin)) * 0.5;
    self.qyParm_levelImageView.frame = CGRectMake(levelImageViewX, levelImageViewY, levelImageViewW, levelImageViewH);
    
    CGFloat experienceLabelX = 0;
    CGFloat experienceLabelY = self.qyParm_levelImageView.bottom + margin;
    CGFloat experienceLabelW = self.width - experienceLabelX * 2;
    self.qyParm_experienceLabel.frame = CGRectMake(experienceLabelX, experienceLabelY, experienceLabelW, experienceLabelH);
    
}

@end

@interface QYCLA_LevelStatementBaseExperienceView ()

@end

static NSString * const reuseId = @"YZELevelStatementBaseExperienceCell";
@implementation QYCLA_LevelStatementBaseExperienceView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    CALayer *line = [[CALayer alloc] init];
    line.hidden = true;
    [self.layer addSublayer:line];
    self.line = line;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"对应等级与经验值";
    titleLabel.font = kGlobelMediumFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    CGFloat insetLeft = kScaleWidth(22);
    CGFloat insetRight = kScaleWidth(22);
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.sectionInset = UIEdgeInsetsMake(0, insetLeft, 0, insetRight);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.itemSize = CGSizeMake((kScaleWidth(60)), ITEM_HEIGHT);
    layout.minimumInteritemSpacing = kScaleWidth(5);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[YZELevelStatementBaseExperienceCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZELevelStatementBaseExperienceCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    return cell;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat titleLabelX = kMargin16;
    CGFloat titleLabelY = kScaleWidth(14);
    CGFloat titleLabelW = self.width - titleLabelX - kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat lineW = kScaleWidth(3);
    CGFloat lineH = kScaleWidth(13);
    CGFloat lineX = kScaleWidth(16);
    CGFloat lineY = titleLabelY + (titleLabelH - lineH) * 0.5;
    self.line.frame = CGRectMake(lineX, lineY, lineW, lineH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = EXPERIENCE_VIEW_TITLE_HEIGHT;
    CGFloat collectionViewW = self.width - collectionViewX * 2;
    CGFloat collectionViewH = self.height - collectionViewY;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}


@end

