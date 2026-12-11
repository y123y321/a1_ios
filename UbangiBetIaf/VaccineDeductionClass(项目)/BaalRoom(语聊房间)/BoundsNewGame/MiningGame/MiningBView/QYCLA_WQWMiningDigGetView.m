
#import "QYCLA_WQWMiningDigGetView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWMiningJpGfitColCell.h"


@interface QYCLA_WQWMiningDigGetView()<UICollectionViewDelegate,UICollectionViewDataSource>

@property(nonatomic, strong) NSArray *giftdataArry;
@property (nonatomic, strong) UICollectionView *qyParm_collectionView;

@end


@implementation QYCLA_WQWMiningDigGetView

- (instancetype)initGet:(BOOL)isDream withDataArray:(NSArray *)array{
    self = [super initWithDream:isDream];
    if (self) {
        self.giftdataArry = array;
        [self qyFunc_setupUI];
        if (array.count == 1) {
            self.qyParm_collectionView.whc_TopSpaceToView(kScaleWidth(30), self.containerTopImg).whc_Size(kScaleWidth(120), kScaleWidth(160));
            [self.containerView viewWithTag:77777].whc_TopSpaceEqualViewOffset(self.containerTopImg, -kScaleWidth(20));
            [self.containerView viewWithTag:8888888].hidden = true;
        }else if(array.count == 2){
            self.qyParm_collectionView.whc_TopSpaceToView(kScaleWidth(30), self.containerTopImg);
        }
    }
    return self;
}

- (void)qyFunc_setupUI {
    self.containerView.whc_SizeWH(kScaleWidth(280)).whc_Center(0, 0);
    NSString *rig = self.isDream?@"2":@"1";

    [self.containerTopImg setImage:kIMAGEMake(kstrForMat(kHMD("mining_get_top"), rig))];

    
    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("mining_get_bg"), rig)];

    [self.containerView addSubview:img1];
    [self.containerView sendSubviewToBack:img1];
    img1.whc_Size(kScaleWidth(320), kScaleWidth(320)).whc_CenterX(0).whc_TopSpaceEqualViewOffset(self.containerTopImg, -kScaleWidth(94));
    [img1.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];

    img1.tag = 77777;
    UIImageView *head1 = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("mining_get_top2"), rig)];

    [self.containerView addSubview:head1];
    head1.whc_Size(kScaleWidth(215), kScaleWidth(68)).whc_CenterX(-kScaleWidth(6)).whc_CenterYToView(-kScaleWidth(20), self.containerTopImg);
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(104), kScaleWidth(125));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = kScaleWidth(3);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_WQWMiningGetGfitColCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningGetGfitColCell")];

    [self.containerView addSubview:collectionView];
    self.qyParm_collectionView = collectionView;
    collectionView.whc_TopSpaceToView(8, self.containerTopImg).whc_CenterX(0).whc_Size(kScaleWidth(216), kScaleWidth(180));

    

}
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}



- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.giftdataArry.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWMiningGetGfitColCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningGetGfitColCell") forIndexPath:indexPath];

    
    WNewGameGiftModel *model = self.giftdataArry[indexPath.row];
    if (self.giftdataArry.count == 1) {
        cell.bgImg.hidden = true;
    }else{
        cell.bgImg.image = kIMAGEMake(self.isDream?kHMD("miing_jop_gif2"):kHMD("miing_jop_gif1"));

    }

    
    [cell.giftImg qyFunc_setImageWithUrl:model.gift_logo];
    cell.giftNameLab.text = [NSString stringWithFormat:@"%@x%@",model.gift_name,model.gift_number];


    return cell;
}

@end

