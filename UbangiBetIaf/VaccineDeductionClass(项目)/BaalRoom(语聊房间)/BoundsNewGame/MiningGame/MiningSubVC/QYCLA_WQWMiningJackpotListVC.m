
#import "QYCLA_WQWMiningJackpotListVC.h"
#import "QYCLA_WQWMiningJpGfitColCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWNewGameModel.h"

@interface QYCLA_WQWMiningJackpotListVC ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *qyParm_collectionView;

@end

@implementation QYCLA_WQWMiningJackpotListVC

- (void)viewDidLoad {
    [super viewDidLoad];

    [self seupUI];
}


- (void)seupUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(104), kScaleWidth(145));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = kScaleWidth(14);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(16), 0, kScaleWidth(16));
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_WQWMiningJpGfitColCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningJpGfitColCell")];

    [self.view addSubview:collectionView];
    self.qyParm_collectionView = collectionView;
    [collectionView whc_AutoSize:0 top:0 right:0 bottom:0];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_modelArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWMiningJpGfitColCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningJpGfitColCell") forIndexPath:indexPath];

    
    WNewGameGiftModel *model = self.qyParm_modelArr[indexPath.row];
    cell.bgImg.image = kIMAGEMake(self.isDream?kHMD("miing_jop_gif2"):kHMD("miing_jop_gif1"));

    [cell.giftImg qyFunc_setImageWithUrl:model.gift_logo];
    cell.giftNameLab.text = model.gift_name;
    cell.giftPiceLab.text = model.gift_coin.isNotBlank?model.gift_coin:@"0";

    return cell;
}

- (void)setQyParm_modelArr:(NSArray *)qyParm_modelArr{
    _qyParm_modelArr = qyParm_modelArr;
    [self.qyParm_collectionView reloadData];
}


- (UIView *)listView{
    return self.view;
}
@end

