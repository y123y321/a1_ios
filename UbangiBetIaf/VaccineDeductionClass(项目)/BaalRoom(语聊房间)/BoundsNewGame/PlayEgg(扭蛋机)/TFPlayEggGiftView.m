
#import "TFPlayEggGiftView.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "UIImageView+Extension.h"
#import "TFPlayEggGiftViewCollectionViewCell.h"
#import "HistoryCollectionViewFlowLayout.h"

@interface TFPlayEggGiftView ()<UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout,UIGestureRecognizerDelegate>
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) UIImageView *imageView;



@end

@implementation TFPlayEggGiftView


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
            
        [self qyFunc_showView];
    }
    return self;
}



- (void)qyFunc_setUpView {
    
    kWeakSelf
    UIView *alphaView = [[UIView alloc] initWithFrame:self.bounds];
    alphaView.userInteractionEnabled = true;
    [self addSubview:alphaView];
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }]];
    
    [self addSubview:self.containerView];
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.offset(0);
        make.width.offset(kScaleWidth(375));
        make.height.offset(kScaleWidth(500));
    }];
    
    self.imageView = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(375), kScaleWidth(500))];
    self.imageView.contentMode = UIViewContentModeScaleToFill;
    self.imageView.image = [UIImage imageNamed:@"playegg_gift_pool_bg"];
    self.imageView.contentMode = UIViewContentModeScaleToFill;
    [self.containerView addSubview:self.imageView];

    
    UIButton *deleteBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [deleteBtn setImage:[UIImage imageNamed:@"playegg_delete"] forState:UIControlStateNormal];
    [self.containerView addSubview:deleteBtn];
    [deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(66));
        make.right.offset(-kScaleWidth(10));
    }];
    [deleteBtn addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    
    
    [self.containerView addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.width.offset(kScaleWidth(375));
        make.top.offset(kScaleWidth(100));
        make.bottom.equalTo(self.imageView).offset(-kScaleWidth(34));
    }];
    
}

- (void)qyFunc_setViewDataWithArray:(NSArray<PlayEggModel *> *)array {
    
    [self.dataSourceArray removeAllObjects];
    [self.dataSourceArray addObjectsFromArray:array];
    [self.collectionView reloadData];
    
}

- (void)qyFunc_showView {
    self.backgroundColor = [UIColor clearColor];
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    CGFloat width = (kScaleWidth(375) - kScaleWidth(42) *2 - kScaleWidth(15) *2)/3 -0.001;
    return  CGSizeMake(width, kScaleWidth(100));
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}
-(__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    TFPlayEggGiftViewCollectionViewCell * cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFPlayEggGiftViewCollectionViewCell" forIndexPath:indexPath];
    cell.model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    return cell;
}

-(UIView *)containerView{
    if (!_containerView) {
        _containerView = [[UIView alloc] initWithFrame:CGRectZero];
        _containerView.backgroundColor = [UIColor clearColor];
    }
    return _containerView;
}


-(UICollectionView *)collectionView{
    if (!_collectionView) {
        HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = kScaleWidth(15);
        layout.minimumLineSpacing = kScaleWidth(15);
        layout.listItemSpace = kScaleWidth(15);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(20), kScaleWidth(42), 0, kScaleWidth(42));
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.dataSource = self;
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.delegate = self;
        [_collectionView registerClass:[TFPlayEggGiftViewCollectionViewCell class] forCellWithReuseIdentifier:@"TFPlayEggGiftViewCollectionViewCell"];
    }
    return _collectionView;
}

@end
