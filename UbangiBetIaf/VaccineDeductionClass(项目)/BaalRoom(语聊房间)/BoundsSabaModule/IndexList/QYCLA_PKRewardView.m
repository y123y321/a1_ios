
#import "QYCLA_PKRewardView.h"

#import "WHC_AutoLayout.h"


@interface WQWPKRewardGiftCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *qyParm_bgImg;

@property (nonatomic, weak) UIImageView *qyParm_giftImg;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_coinLabel;

@end

@implementation WQWPKRewardGiftCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.contentView.backgroundColor = [UIColor clearColor];
        
        
  
        UIImageView *bg1 = [UIImageView new];
        self.qyParm_bgImg = bg1;
        [self.contentView addSubview:self.qyParm_bgImg];
        self.qyParm_bgImg.whc_Center(0, 0).whc_Size(kScaleWidth(110), kScaleWidth(128));

        UIImageView *iconImageView = [[UIImageView alloc] init];
        iconImageView.contentMode = UIViewContentModeScaleAspectFit;
        [self.contentView addSubview:iconImageView];
        self.qyParm_giftImg = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kTitleColor222;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        UILabel *titleLabel2 = [[UILabel alloc] init];
        titleLabel2.font = kGlobelRegularFont(10);
        titleLabel2.textColor = kTitleColor999;
        [self.contentView addSubview:titleLabel2];
        self.qyParm_coinLabel = titleLabel2;
        
        iconImageView.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_TopSpaceEqualViewOffset(bg1, kMargin16).whc_CenterX(0);
        titleLabel.whc_CenterX(0).whc_TopSpaceToView(6, iconImageView);
        titleLabel2.whc_CenterX(0).whc_TopSpaceToView(3, titleLabel);
    }
    return self;
}


@end


@interface QYCLA_PKRewardView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (strong,nonatomic) UICollectionView *collectionView;
@property(nonatomic, strong) UIImage *qyParm_bgImg;

@end

@implementation QYCLA_PKRewardView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kScaleWidth(300), kScaleWidth(500));
        
        UIImage *img2 = kIMAGEMake(kHMD("room_pk_back_gift_bg"));

        UIImageView *img = [[UIImageView alloc]initWithImage:[img2 resizableImageWithCapInsets:UIEdgeInsetsMake(img2.size.height * 0.5 -1, 0, img2.size.height * 0.5 , 0) resizingMode:UIImageResizingModeStretch]];
        [self addSubview:img];
        [img whc_AutoSize:0 top:0 right:0 bottom:0];
        
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 15;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake(kScaleWidth(132), kScaleWidth(140));
        self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        self.collectionView.delegate = self;
        self.collectionView.dataSource = self;
        self.collectionView.showsVerticalScrollIndicator = NO;
        self.collectionView.showsHorizontalScrollIndicator = NO;
        self.collectionView.backgroundColor = [UIColor clearColor];
        [self.collectionView registerClass:[WQWPKRewardGiftCell class] forCellWithReuseIdentifier:kHMD("WQWPKRewardGiftCell")];


        [self addSubview:self.collectionView];
        self.collectionView.whc_Width(kScaleWidth(270)).whc_CenterX(0).whc_TopSpace(70).whc_BottomSpace(kScaleWidth(10));
        
        self.qyParm_bgImg = [UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kRGBColor(0xffffff, 0.5);
            corner.borderColor = kColor(0xE99706);
            corner.borderWidth = 1.5;
            corner.radius = QQRadiusMakeSame(6);
        } size:CGSizeMake(kScaleWidth(110), kScaleWidth(128))];

    }
    return self;
}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    if (self.data.count == 1) {
        return CGSizeMake(kScaleWidth(136), kScaleWidth(140));
    }
    return CGSizeMake(kScaleWidth(132), kScaleWidth(140));
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.data.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    WQWPKRewardGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWPKRewardGiftCell") forIndexPath:indexPath];

    [cell.qyParm_bgImg setImage:self.qyParm_bgImg];
    
    NSDictionary *dic = self.data[indexPath.row];
    [cell.titleLabel setText:[dic objectForKey:kHMD("gift_name")]];

    [cell.qyParm_coinLabel setText:[dic objectForKey:kHMD("gift_coin")]];

    [cell.qyParm_giftImg qyFunc_setImageWithUrl:[dic objectForKey:kHMD("gift_logo")]];

    return cell;
}

- (void)setData:(NSArray *)data{
    _data = data;
    if (data.count > 0) {
        if (data.count > 2) {
            self.height = 70 + (kScaleWidth(140) + 15)*2;
        }else{
            self.height = 70 + kScaleWidth(140) + 15;
        }
    }
    [self.collectionView reloadData];
    
}

@end
