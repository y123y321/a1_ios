
#import "QYCLA_ZoneSelecMoodView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_TagViewModel.h"

@interface ZoneMoodCell : UICollectionViewCell

@property(nonatomic, weak) UIView *bgView;
@property(nonatomic, weak) QYCLA_BUserImageView *centImg;
@property(nonatomic, weak) UILabel *titleLab;

- (void)cellSetDataModel:(WPostsMoodModel *)model;

@end

@implementation ZoneMoodCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIView *viewBg = [UIView new];
    [self.contentView addSubview:viewBg];
    self.bgView = viewBg;

    viewBg.backgroundColor = kBackgroundColor;
    viewBg.layer.cornerRadius = kScaleWidth(12);
    viewBg.layer.borderWidth = 1;
    
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:img];
    self.centImg = img;
    
    
    UILabel *lab = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    self.titleLab = lab;
    [self.contentView addSubview:lab];

    viewBg.whc_SizeWH(kScaleWidth(62)).whc_CenterX(0).whc_TopSpace(0);
    
    img.whc_SizeWH(kScaleWidth(26)).whc_CenterToView(CGPointZero, viewBg);
    lab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(8), viewBg);
    
    
}

- (void)cellSetDataModel:(WPostsMoodModel *)model{
    self.titleLab.text = model.mood_word;
    [self.centImg qyFunc_setImageWithUrl:model.mood_icon];
    if (model.isSelect) {
        self.bgView.layer.borderColor = kColor(0xFFCB61).CGColor;
    }else{
        self.bgView.layer.borderColor = [UIColor clearColor].CGColor;
    }
}

@end



@interface QYCLA_ZoneSelecMoodView()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSIndexPath *indexPath;


@end


@implementation QYCLA_ZoneSelecMoodView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    [self addSubview:lab1];
    lab1.whc_TopSpace(kMargin16).whc_LeftSpace(kScaleWidth(20));
    lab1.text = @"此刻的心情";
    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    [self addSubview:lab2];
    lab2.whc_TopSpace(kScaleWidth(46)).whc_LeftSpace(kScaleWidth(20));
    lab2.text = @"每一刻的感受都值得被记录～";

    UIButton *ribtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:@"保存"];
    [self addSubview:ribtn];
    ribtn.whc_TopSpace(kMargin16).whc_RightSpace(kScaleWidth(24));
    [ribtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
    }];
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(62 + 24), kScaleWidth(110));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[ZoneMoodCell class] forCellWithReuseIdentifier:kHMD("cell")];

    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(14), 15, kScaleWidth(14));
    [self addSubview:collectionView];
    self.collectionView = collectionView;

    collectionView.whc_LeftSpace(0).whc_TopSpaceToView(kScaleWidth(24), lab2).whc_RightSpace(0).whc_BottomSpace(0);

}

- (void)setDataArray:(NSArray *)dataArray{
    _dataArray = dataArray;
    self.size = CGSizeMake(kWidth, kScaleWidth(90) + 15 + ceil(dataArray.count / 4.0) * kScaleWidth(110));
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    ZoneMoodCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell") forIndexPath:indexPath];

    WPostsMoodModel *model = self.dataArray[indexPath.row];
    [cell cellSetDataModel:model];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    WPostsMoodModel *model = self.dataArray[indexPath.row];
    if (!self.indexPath) {
        self.indexPath = indexPath;
        model.isSelect = true;
    }else{
        if (self.indexPath == indexPath) {
            self.indexPath = nil;
            model.isSelect = false;
        }else{
            WPostsMoodModel *model2 = self.dataArray[self.indexPath.row];
            model2.isSelect = false;
            model.isSelect = true;
            self.indexPath = indexPath;
        }
    }
    [collectionView reloadData];

    if (self.clickBlock) {
        if (!self.indexPath) {
            self.clickBlock(-1);
        }else{
            self.clickBlock(indexPath.row);
        }
    }
}

- (void)clearSelect{
    self.indexPath = nil;
    for (WPostsMoodModel *model in self.dataArray) {
        model.isSelect = false;
    }
}

- (void)reloadData {
    [self.collectionView reloadData];
}



@end

