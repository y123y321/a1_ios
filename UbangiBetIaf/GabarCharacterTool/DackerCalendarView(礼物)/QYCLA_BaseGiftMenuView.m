
#import "QYCLA_BaseGiftMenuView.h"
#import "QYCLA_BaseGiftModel.h"
#import "QYCLA_BaseGiftDetailView.h"
#import "WHC_AutoLayout.h"

@interface YZEBaseGiftMenuCell : UICollectionViewCell

@property (nonatomic, weak) UILabel *qyParm_typeLabel;
@property (nonatomic, weak) UILabel *qyParm_btmLabel;

@end

@implementation YZEBaseGiftMenuCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UILabel *qyParm_typeLabel = [[UILabel alloc] init];
        qyParm_typeLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_typeLabel.font = kGlobelRegularFont(14);
        [self.contentView addSubview:qyParm_typeLabel];
        self.qyParm_typeLabel = qyParm_typeLabel;
        
        UILabel *btmLab = [UILabel new];
        self.qyParm_btmLabel = btmLab;
        btmLab.hidden = true;
        btmLab.backgroundColor = kWhiteColor;
        [self.contentView addSubview:btmLab];
        btmLab.layer.cornerRadius = 1;
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftModel *)model {
    
    self.qyParm_typeLabel.text = model.category_name;
    
    if (model.isSelect == YES) {
        self.qyParm_btmLabel.hidden = false;
        self.qyParm_typeLabel.textColor = kWhiteColor;
    } else {
        self.qyParm_btmLabel.hidden = true;
        self.qyParm_typeLabel.textColor = [kWhiteColor colorWithAlphaComponent:0.5];
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_typeLabel.frame = self.bounds;
    self.qyParm_btmLabel.frame = CGRectMake(0, self.height - 5, 10, 2);
    self.qyParm_btmLabel.centerX = self.qyParm_typeLabel.centerX;
}

@end

@interface QYCLA_BaseGiftMenuView ()<UICollectionViewDataSource, UICollectionViewDelegate, YZEBaseGiftDetailViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) CAGradientLayer *qyParm_gradientLayer;

@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
@property (nonatomic, strong) NSMutableArray *qyParm_giftViewArray;
@property (nonatomic, assign) NSInteger qyParm_selectGiftIndex;
@property (nonatomic, assign) NSInteger qyParm_selectViewIndex;

@end
static NSString * const reuseId = @"YZEBaseGiftMenuCell";
@implementation QYCLA_BaseGiftMenuView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[YZEBaseGiftMenuCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, 0, kScaleWidth(20));
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    
    UIButton *qyParm_packButton = [[UIButton alloc] init];
    [qyParm_packButton setTitle:@" 背包" forState:UIControlStateNormal];
    [qyParm_packButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("lw_bbBg")] forState:(UIControlStateNormal)];

    [qyParm_packButton setTitleColor:[kWhiteColor colorWithAlphaComponent:0.5] forState:UIControlStateNormal];
    [qyParm_packButton setTitleColor:kWhiteColor forState:UIControlStateSelected];
    qyParm_packButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_packButton addTarget:self action:@selector(qyFunc_touchPack) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_packButton];
    self.qyParm_packButton = qyParm_packButton;
    
    
    CAGradientLayer *layer  = [CAGradientLayer layer];
    UIColor *colorOne = [UIColor colorWithRed:(216/255.0) green:(0/255.0) blue:(18/255.0) alpha:1.0];
    UIColor *colorTwo = [UIColor colorWithRed:(216/255.0) green:(0/255.0) blue:(18/255.0) alpha:0.0];
    layer.colors = @[(__bridge id)colorOne.CGColor,(__bridge id)colorOne.CGColor,(__bridge  id)colorTwo.CGColor,(__bridge  id)colorOne.CGColor,(__bridge  id)colorOne.CGColor];
    layer.locations = @[@0.1,@0.17,@0.172,@0.3,@0.31];
    
    layer.startPoint = CGPointMake(1, 0);
    layer.endPoint = CGPointMake(0, 0);
    [self.layer setMask:layer];
    _qyParm_gradientLayer = layer;
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array needSelectDefault:(BOOL)needSelectDefault {
    
    [self.dataSourceArray removeAllObjects];
 
    [self.dataSourceArray addObjectsFromArray:array];

    [self.collectionView reloadData];
    
    if (needSelectDefault == YES) {
        if (self.dataSourceArray.count > 0) {
            
            [self collectionView:self.collectionView didSelectItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0]];
        }
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBaseGiftMenuCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_BaseGiftModel *model = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    for (NSInteger i = 0; i < self.dataSourceArray.count; ++i) {
        QYCLA_BaseGiftModel *qyParm_giftModel = self.dataSourceArray[i];
        qyParm_giftModel.isSelect = (i == indexPath.row);
    }
    [_collectionView reloadData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_meneView:didSelectItemAtIndex:)]) {
        [self.delegate qyFunc_meneView:self didSelectItemAtIndex:indexPath.item];
    }

}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftModel *model = self.dataSourceArray[indexPath.item];
    NSInteger width = [model.category_name qyFunc_sizeWithFont:kGlobelRegularFont(14) maxH:kScaleWidth(20)].width + kScaleWidth(15);
    
    return CGSizeMake(kScaleWidth(width), kScaleWidth(34));
}




- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
}




- (void)scrollToMenuIndex:(NSInteger)index
{
    for (NSInteger i = 0; i < self.dataSourceArray.count; ++i) {
        QYCLA_BaseGiftModel *qyParm_giftModel = self.dataSourceArray[i];
        qyParm_giftModel.isSelect = (i == index);
    }
    [_collectionView reloadData];
}

- (void)qyFunc_touchPack {
    
    for (QYCLA_BaseGiftModel *qyParm_giftModel in self.dataSourceArray) {
        qyParm_giftModel.isSelect = NO;
    }
    
    [self.collectionView reloadData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchPackWithMeneView:)]) {
        [self.delegate qyFunc_didTouchPackWithMeneView:self];
    }
}

- (void)qyFunc_setPackStatus:(BOOL)isSelect {
    
    self.qyParm_packButton.selected = isSelect;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
   
    
    CGFloat packButtonW = [self.qyParm_packButton.titleLabel.text qyFunc_sizeWithFont:self.qyParm_packButton.titleLabel.font].width + kScaleWidth(15);

    
    CGFloat collectionViewX = kScaleWidth(10);
    CGFloat collectionViewY = 0;
    CGFloat collectionViewW = self.width - collectionViewX * 2 - packButtonW - kScaleWidth(8);
    CGFloat collectionViewH = self.height - collectionViewY * 2;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);

    CGFloat packButtonX = self.width - packButtonW - kScaleWidth(15);
    CGFloat packButtonY = 0;
    CGFloat packButtonH = self.height - collectionViewY * 2;
    self.qyParm_packButton.frame = CGRectMake(packButtonX, packButtonY, packButtonW, packButtonH);

    self.qyParm_gradientLayer.frame = self.bounds;

}


- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)qyParm_giftViewArray {
    
    if (!_qyParm_giftViewArray) {
        _qyParm_giftViewArray = [NSMutableArray array];
    }
    return _qyParm_giftViewArray;
    
}

@end
