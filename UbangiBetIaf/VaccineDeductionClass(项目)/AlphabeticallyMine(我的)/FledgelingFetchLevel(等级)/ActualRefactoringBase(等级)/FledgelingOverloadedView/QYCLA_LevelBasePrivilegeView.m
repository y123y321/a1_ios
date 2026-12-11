
#define ITEM_HEIGHT  kScaleWidth(145)

#import "QYCLA_LevelBasePrivilegeView.h"

@interface YZELevelBasePrivilegeCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *imageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;

@end

@implementation YZELevelBasePrivilegeCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *imageView = [[UIImageView alloc] init];
    [self.contentView addSubview:imageView];
    self.imageView = imageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(15);
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.numberOfLines = 0;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    detailLabel.font = kGlobelRegularFont(10);
    detailLabel.numberOfLines = 0;
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
}

- (void)qyFunc_setCellDataWithModel:(YZELevelBaseRuleModel *)model indexPath:(NSIndexPath *)indexPath {
    
    
    self.imageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageName];
    
    self.detailLabel.textColor = model.detailColor;
    
    self.titleLabel.text = model.title;
    
    self.detailLabel.text = model.detail;
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.imageView.frame = self.bounds;
    
    CGFloat maxWidth = kScaleWidth(90);
    
    
    
    CGFloat titleLabelH = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font maxW:maxWidth].height;

 
    CGFloat titleLabelY = kScaleWidth(38);
    
    if (!self.detailLabel.text.isNotBlank) {
        titleLabelY = (self.height - titleLabelH) * 0.5;
    }
    
    CGFloat titleLabelW = maxWidth;
    CGFloat titleLabelX = (self.width - titleLabelW) * 0.5;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    if (self.detailLabel.text.isNotBlank) {
        CGFloat detailLabelH = [self.detailLabel.text qyFunc_sizeWithFont:self.detailLabel.font maxW:maxWidth].height;
        CGFloat detailLabelX = titleLabelX;
        CGFloat detailLabelY = self.titleLabel.bottom + kScaleWidth(15);
        CGFloat detailLabelW = titleLabelW;
        self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    } else {
        
        self.detailLabel.frame = CGRectZero;
        
    }
    
}

@end

@interface QYCLA_LevelBasePrivilegeView ()<UICollectionViewDataSource>


@property (nonatomic, weak) UICollectionView *collectionView;

@end
static NSString * const reuseId = @"YZELevelBasePrivilegeCell";

@implementation QYCLA_LevelBasePrivilegeView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_leftImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_leftImageView];
    self.qyParm_leftImageView = qyParm_leftImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"等级特权";
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(15);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UIImageView *qyParm_rightImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_rightImageView];
    self.qyParm_rightImageView = qyParm_rightImageView;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(113), ITEM_HEIGHT);
    layout.minimumLineSpacing = kScaleWidth(6);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = kColor(0xffffff);
    collectionView.dataSource = self;
    [collectionView registerClass:[YZELevelBasePrivilegeCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(12), 0, kScaleWidth(12));
    [self addSubview:collectionView];
    self.collectionView = collectionView;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZELevelBasePrivilegeCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item] indexPath:indexPath];

    return cell;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelW = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font].width;
    CGFloat titleLabelX = (self.width - titleLabelW) * 0.5;
    CGFloat titleLabelY = kScaleWidth(17);
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat leftImageViewW = kScaleWidth(113);
    CGFloat leftImageViewH = kScaleWidth(11);
    CGFloat leftImageViewX = self.titleLabel.left - leftImageViewW - kMargin16;
    CGFloat leftImageViewY = titleLabelY + (titleLabelH - leftImageViewH) * 0.5;
    self.qyParm_leftImageView.frame = CGRectMake(leftImageViewX, leftImageViewY, leftImageViewW, leftImageViewH);
    
    CGFloat rightImageViewX = self.titleLabel.right + kMargin16;
    CGFloat rightImageViewY = leftImageViewY;
    CGFloat rightImageViewW = leftImageViewW;
    CGFloat rightImageViewH = leftImageViewH;
    self.qyParm_rightImageView.frame = CGRectMake(rightImageViewX, rightImageViewY, rightImageViewW, rightImageViewH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = kScaleWidth(46);
    CGFloat collectionViewW = self.width - collectionViewX * 2;
    CGFloat collectionViewH = ITEM_HEIGHT;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
