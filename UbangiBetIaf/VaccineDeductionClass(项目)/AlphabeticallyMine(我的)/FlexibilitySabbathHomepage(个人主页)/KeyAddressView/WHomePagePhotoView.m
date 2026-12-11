
#import "WHomePagePhotoView.h"

#import "WHC_AutoLayout.h"

#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_EditAlbumController.h"





@interface WHomePagePhotoCell : UICollectionViewCell

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;


@end

@implementation WHomePagePhotoCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
        coverImg.contentMode = UIViewContentModeScaleAspectFill;

        self.roomCoverImg = coverImg;
        [self.contentView addSubview:coverImg];
        [coverImg whc_AutoSize:0 top:0 right:0 bottom:0];
        [coverImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    }
    return self;
}

- (void)layoutSubviews{
    [super layoutSubviews];
}


@end





@interface WHomePagePhotoView()<UICollectionViewDelegate,UICollectionViewDataSource>

@property(nonatomic, strong) UICollectionView *collectionView;

@end

@implementation WHomePagePhotoView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];

    }
    return self;
}

- (void)setupUI {
    UILabel *lab = [UILabel new];
    lab.textColor  = kTitleColor222;
    lab.font = kGlobelMediumFont(14);
    [self addSubview:lab];
    
    lab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(0);
    self.qyParm_titleLab = lab;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(64), kScaleWidth(64));
    layout.minimumInteritemSpacing = kScaleWidth(16);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin16, 0, kWidth - kMargin16, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView registerClass:[WHomePagePhotoCell class] forCellWithReuseIdentifier:kHMD("WHomePagePhotoCell")];

    collectionView.backgroundColor = kWhiteColor;
    collectionView.contentInset = UIEdgeInsetsMake(0, kMargin16, 0, kMargin16);
    self.collectionView = collectionView;
    [self addSubview:collectionView];
    collectionView.whc_TopSpace(kScaleWidth(28)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(65));

}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    WHomePagePhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePagePhotoCell") forIndexPath:indexPath];

    if (self.qyParm_isMy && self.dataArr.count < 9 && indexPath.row == self.dataArr.count-1) {
        [cell.roomCoverImg setImage:kIMAGEMake(self.dataArr[indexPath.row])];
    }else{
        [cell.roomCoverImg qyFunc_setImageUserWithUrl:self.dataArr[indexPath.row]];
    }
    return cell;
}

- (void)setDataArr:(NSArray *)dataArr{
    NSMutableArray *arr = dataArr.mutableCopy;
    if (self.qyParm_isMy && dataArr.count < 9) {
        [arr addObject:kHMD("img_add_new")];

    }
    _dataArr = arr;
    [self.collectionView reloadData];
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.qyParm_isMy && self.dataArr.count < 9&&indexPath.row == self.dataArr.count-1) {
        QYCLA_EditAlbumController *album = [[QYCLA_EditAlbumController alloc] init];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:album animated:YES];
        return;
    }
    NSInteger count = self.dataArr.count;
    if (self.qyParm_isMy && count < 9) {
        count -= 1;
    }
    UIView *qyParm_fromView = nil;
    NSMutableArray *items = [NSMutableArray new];
    for (NSInteger i = 0; i <count ; i++) {
        WHomePagePhotoCell *cell = [collectionView cellForItemAtIndexPath:[NSIndexPath indexPathForRow:i inSection:0]];

        YYPhotoGroupItem *item = [YYPhotoGroupItem new];
        item.qyParm_thumbView = cell.roomCoverImg;
        item.qyParm_largeImageURL = [NSURL URLWithString:self.dataArr[i]];
        [items addObject:item];
        if (i == indexPath.row) {
            qyParm_fromView = cell.roomCoverImg;
        }
    }
    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [view qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:YES completion:nil];
    


}

@end



