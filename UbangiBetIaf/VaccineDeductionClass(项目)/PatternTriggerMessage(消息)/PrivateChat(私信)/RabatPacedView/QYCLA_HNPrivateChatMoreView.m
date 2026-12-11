#define MAX_COLUMN_ONE_PAGE 6
#import "QYCLA_HNPrivateChatMoreView.h"

static CGFloat const qyParm_HI_TOTAL_TIME = 5.0;

@implementation HNPrivateChatMoreItem

+ (instancetype)qyFunc_moreItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_itemHandler:(void (^)(HNPrivateChatMoreItem * _Nonnull))qyParm_itemHandler
{
    
    return [self qyFunc_moreItemWithImageName:imageName title:title qyParm_isFlash:NO qyParm_itemHandler:qyParm_itemHandler];
}

+ (instancetype)qyFunc_moreItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_isFlash:(BOOL)qyParm_isFlash qyParm_itemHandler:(void (^)(HNPrivateChatMoreItem * _Nonnull))qyParm_itemHandler {
    
    HNPrivateChatMoreItem *item = [[HNPrivateChatMoreItem alloc] init];
    item.imageName = imageName;
    item.qyParm_isFlash = qyParm_isFlash;
    item.title = title;
    item.qyParm_itemHandler = qyParm_itemHandler;
    item.isSelect = NO;
    
    return item;
}


@end


@interface HNPrivateChatMoreCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, strong) UILabel *qyParm_countdownLabel;


@end

@implementation HNPrivateChatMoreCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        iconImageView.contentMode = UIViewContentModeCenter;
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kTitleColor666;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        
        self.qyParm_countdownLabel = [[UILabel alloc] init];
        self.qyParm_countdownLabel.text = @"5";




        self.qyParm_countdownLabel.hidden = YES;
        self.qyParm_countdownLabel.textAlignment = NSTextAlignmentCenter;
        self.qyParm_countdownLabel.font = kGlobelRegularFont(14);
        self.qyParm_countdownLabel.textColor = [UIColor whiteColor];
        self.qyParm_countdownLabel.backgroundColor = kRGBColor(0x000000, 0.5);
        [self.contentView addSubview:self.qyParm_countdownLabel];
        
    }
    return self;
}

- (void)hn_setCellDataWithItem:(HNPrivateChatMoreItem *)item {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:item.imageName];
    
    self.titleLabel.text = item.title;
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat iconImageViewX = 0;
    CGFloat iconImageViewY = 0;
    CGFloat iconImageViewW = self.width;
    CGFloat iconImageViewH = kScaleWidth(30);
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(38);
    CGFloat titleLabelW = self.width;
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat countdownW = kScaleWidth(25);
    CGFloat countdownH = kScaleWidth(25);
    CGFloat countdownX = (self.width - countdownW) * 0.5;
    CGFloat countdownY = kScaleWidth(2);
    self.qyParm_countdownLabel.frame = CGRectMake(countdownX, countdownY, countdownW, countdownH);
    
    [self.qyParm_countdownLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
}

@end




@interface QYCLA_HNPrivateChatMoreView () <UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView  *collectionView;
@property (nonatomic, strong) NSMutableArray *items;

@property (nonatomic, strong) NSTimer *qyParm_hiTimer;
@property (nonatomic, assign) CGFloat qyParm_hiTime;

@property (nonatomic, assign) BOOL qyParm_isCilk;

@property (nonatomic, strong) HNPrivateChatMoreCell *qyParm_hiCell;


@end
static NSString *const reuseId = @"HNPrivateChatMoreCell";
@implementation QYCLA_HNPrivateChatMoreView


- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = kColor(0xffffff);
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(self.width * 1.0 / MAX_COLUMN_ONE_PAGE, kScaleWidth(60));
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(25, 15, self.frame.size.width-50, kScaleWidth(60)) collectionViewLayout:layout];
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.showsVerticalScrollIndicator = NO;
        collectionView.backgroundColor = kColor(0xffffff);
        collectionView.pagingEnabled = YES;
        collectionView.delegate = self;
        collectionView.dataSource = self;
        [collectionView registerClass:[HNPrivateChatMoreCell class] forCellWithReuseIdentifier:reuseId];
        [self addSubview:collectionView];
        self.collectionView = collectionView;
        
        self.qyParm_hiTime = qyParm_HI_TOTAL_TIME;
    }
    return self;
}


- (void)qyFunc_loadMoreItems:(NSArray<HNPrivateChatMoreItem *> *)items {
    
    [self.items removeAllObjects];
    

    for (HNPrivateChatMoreItem *item in items) {
        
        [self.items addObject:item];
    }

    [self.collectionView reloadData];

}






- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.items.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    HNPrivateChatMoreCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell hn_setCellDataWithItem:self.items[indexPath.item]];
    
    
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (_qyParm_isCilk && indexPath.row == 2) {
        return;
    }
    
    if (indexPath.row == 2) {
        _qyParm_hiCell = (HNPrivateChatMoreCell *)[collectionView cellForItemAtIndexPath:indexPath];
    }
    HNPrivateChatMoreItem *item = self.items[indexPath.item];
    
    if (item.qyParm_itemHandler) {
        item.qyParm_itemHandler(item);
    }
    
    _qyParm_isCilk = YES;
    if (!self.qyParm_hiTimer) {
        self.qyParm_hiTimer = [NSTimer timerWithTimeInterval:0.1 target:self selector:@selector(qyFunc_hiTimeAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.qyParm_hiTimer forMode:NSRunLoopCommonModes];
    }
    
}

- (void)qyFunc_hiTimeAction {
    
    self.qyParm_hiTime -= 0.1;
    if (self.qyParm_hiTime <= 0) {
        self.qyParm_hiTime = qyParm_HI_TOTAL_TIME;
        if (self.qyParm_hiTimer) {
            [self.qyParm_hiTimer invalidate];
            self.qyParm_hiTimer = 0;
        }
        _qyParm_isCilk = NO;
        _qyParm_hiCell.qyParm_countdownLabel.hidden = YES;
        _qyParm_hiCell.qyParm_countdownLabel.text = @"5";




    } else {
        _qyParm_hiCell.qyParm_countdownLabel.hidden = NO;
        _qyParm_hiCell.qyParm_countdownLabel.text = [NSString stringWithFormat:kHMD("%.0f"),self.qyParm_hiTime];



    }
}

- (NSMutableArray *)items {
    
    if (!_items) {
        _items = [NSMutableArray array];
    }
    return _items;
}

- (void)qyFunc_clickToReturnBack {
    
    [self.items removeAllObjects];
   

}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}

@end




 








