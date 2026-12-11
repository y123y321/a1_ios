
#import "QYCLA_UserBackGiftView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_UserBackGiftView()<UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property(nonatomic, weak) UILabel *titleLab;
@property(nonatomic, weak) UILabel *tipLab;
@property(nonatomic, weak) UICollectionView *giftView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

@implementation QYCLA_UserBackGiftView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kScaleWidth(274), kScaleWidth(370));
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIImageView *bggView = [UIImageView qyFunc_markImageByName:kHMD("uback_bg2")];

    [self addSubview:bggView];
    
    [bggView.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:kHMD("key")];

    
    UIImageView *bggView1 = [UIImageView qyFunc_markImageByName:kHMD("uback_bg")];

    [self addSubview:bggView1];
    UIImageView *bggView2 = [UIImageView qyFunc_markImageByName:kHMD("uback_bg3")];

    [self addSubview:bggView2];

    bggView.whc_SizeWH(kScaleWidth(240)).whc_CenterX(0).whc_TopSpace(0);
    bggView1.whc_Size(kScaleWidth(274), kScaleWidth(295)).whc_CenterX(0).whc_TopSpace(kScaleWidth(70));
    bggView2.whc_Size(kScaleWidth(152), kScaleWidth(94)).whc_CenterX(0).whc_TopSpace(kMargin15);
    
    
    UILabel *titlab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    titlab.textAlignment = NSTextAlignmentCenter;
    titlab.numberOfLines = 2;
    
    UILabel *titlab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    titlab2.textAlignment = NSTextAlignmentCenter;
    titlab2.numberOfLines = 2;

    self.titleLab = titlab;
    self.tipLab = titlab2;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(100), kScaleWidth(100));
    layout.minimumLineSpacing = kScaleWidth(12);
    layout.minimumInteritemSpacing = 0;

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("cell")];

    self.giftView = collectionView;
    
    [self addSubview:titlab];
    [self addSubview:titlab2];
    [self addSubview:collectionView];
    titlab.whc_LeftSpace(kScaleWidth(40)).whc_RightSpace(kScaleWidth(40)).whc_TopSpace(kScaleWidth(110)).whc_HeightAuto();
    
    titlab2.whc_LeftSpace(kScaleWidth(40)).whc_RightSpace(kScaleWidth(40)).whc_BottomSpace(kScaleWidth(30)).whc_HeightAuto();
    collectionView.whc_TopSpaceToView(10, titlab).whc_LeftSpace(30).whc_RightSpace(30).whc_BottomSpaceToView(-10, titlab2);
    
}

- (void)setDatadic:(NSDictionary *)datadic{
    _datadic = datadic;
    if (datadic[kHMD("title")]) {

        self.titleLab.text = datadic[kHMD("title")];

    }
    if (datadic[kHMD("tips")]) {

        self.tipLab.text = datadic[kHMD("tips")];

    }
    NSArray *arr = datadic[kHMD("reward")];

    self.dataSourceArray = arr;
    [self.giftView reloadData];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell") forIndexPath:indexPath];

    if (![cell.contentView viewWithTag:111]) {
        UIImageView *img1 = [UIImageView new];
        img1.tag = 111;
        [cell.contentView addSubview:img1];
        UILabel *lab1 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(10)];
        lab1.tag = 222;
        lab1.textAlignment = NSTextAlignmentCenter;
        [cell.contentView addSubview:lab1];
        img1.whc_SizeWH(kScaleWidth(70)).whc_CenterX(0).whc_TopSpace(5);
        lab1.whc_TopSpaceToView(0, img1).whc_BottomSpace(0).whc_LeftSpace(3).whc_RightSpace(3);
    }
    UIImageView *img1 = [cell.contentView viewWithTag:111];
    UILabel *lab1 = [cell.contentView viewWithTag:222];
    NSDictionary *dic = self.dataSourceArray[indexPath.row];
    lab1.text = [NSString stringWithFormat:@"%@ %@",dic[@"name"],dic[@"effective"]];
    [img1 qyFunc_setImageWithUrl:dic[kHMD("icon")]];


    return cell;
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.dataSourceArray.count == 1) {
        return CGSizeMake(kScaleWidth(190), kScaleWidth(100));
    }
    return CGSizeMake(kScaleWidth(100), kScaleWidth(100));
}


@end
