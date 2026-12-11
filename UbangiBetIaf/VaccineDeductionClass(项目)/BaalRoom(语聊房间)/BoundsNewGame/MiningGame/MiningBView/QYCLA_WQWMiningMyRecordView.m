
#import "QYCLA_WQWMiningMyRecordView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWMiningJpGfitColCell.h"
#import "QYCLA_WQWNewGameModel.h"
#import "UIScrollView+EmptyDataSet.h"


@interface QYCLA_WQWMiningMyRecordView()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) UICollectionView *qyParm_collectionView;
@property(nonatomic, strong) NSArray *giftdataArry;

@end

@implementation QYCLA_WQWMiningMyRecordView

- (instancetype)initWithDream:(BOOL)isDream{
    self = [super initWithDream:isDream];
    if (self) {
        [self qyFunc_setupUI];
        [self qyFunc_getData];
    }
    return self;
}

- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getMyMiningListPage:@{} qySucHandler:^(id _Nonnull responseObject) {
        NSArray *arry = [NSArray yy_modelArrayWithClass:[WMiningRecordModel class] json:[[responseObject objectForKey:@"list"] yy_modelToJSONString]];

        weakSelf.giftdataArry = arry;
        [weakSelf.qyParm_collectionView reloadData];
    } qyParm_endRefresh:^{
    } tableView:self.qyParm_collectionView];
}


- (void)qyFunc_setupUI {
    [self.containerTopImg setImage:kIMAGEMake(self.isDream?kHMD("mining_rec_toph2"):kHMD("mining_rec_toph1"))];

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    CGFloat widh = floor((kWidth-kScaleWidth(24))/3.0);
    layout.itemSize = CGSizeMake(widh, floor(kScaleWidth(140)));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, kScaleWidth(16), 0);
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_WQWMiningGetGfitColCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningGetGfitColCell")];

    [collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("qyParm_headerReuseId")];

    [collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:kHMD("qyParm_headerReuseId2")];

    collectionView.emptyDataSetSource = self;

    [self.containerView addSubview:collectionView];
    self.qyParm_collectionView = collectionView;
    collectionView.whc_TopSpaceToView(20, self.containerTopImg).whc_CenterX(0).whc_Width(widh*3).whc_BottomSpace(0);
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(self.width, kScaleWidth(44));
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForFooterInSection:(NSInteger)section
{
    return CGSizeMake(self.width, kScaleWidth(28));
}


- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath{
    if ([kind isEqualToString:UICollectionElementKindSectionHeader]) {

        UICollectionReusableView *qyParm_headerView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("qyParm_headerReuseId") forIndexPath:indexPath];

        
        if (![qyParm_headerView viewWithTag:888]) {
            UIImageView *img1 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
                corner.fillColor = self.isDream?kColor(0xC4D7F3): kColor(0xC4D7F3);//196 215 243
                corner.radius = QQRadiusMake(kScaleWidth(12), kScaleWidth(12), 0, 0);
            } size:CGSizeMake(kScaleWidth(351), kScaleWidth(44))]];
            img1.tag = 888;
            [qyParm_headerView addSubview:img1];
            img1.whc_Center(0, 0);
            
            UILabel *lab2 = [UILabel newLabByColor:self.isDream?kColor(0xffffff): kColor(0xffffff) font:kRegularF14];
            lab2.tag = 33;
            [qyParm_headerView addSubview:lab2];
            lab2.whc_LeftSpace(kScaleWidth(12)).whc_CenterY(0);
            UILabel *lab22 = [UILabel newLabByColor:[self.isDream?kColor(0xffffff): kColor(0xffffff) colorWithAlphaComponent:1] font:kGlobelRegularFont(12)];
            lab22.tag = 55;
            [qyParm_headerView addSubview:lab22];
            lab22.whc_RightSpace(kScaleWidth(12)).whc_CenterY(0);

        }
        
        UILabel *lab2 = [qyParm_headerView viewWithTag:33];
        UILabel *lab22 = [qyParm_headerView viewWithTag:55];
        WMiningRecordModel *model = self.giftdataArry[indexPath.section];
        NSString *str1 = @"梦幻";
        if ([model.type isEqualToString:kHMD("mining_lucky")]) {

            str1 = @"";
        }
        lab2.text = [NSString stringWithFormat:@"%@许愿瓶-%@次",str1,model.number];
        lab22.text = [model.create_time qyFunc_returnThisYearDateFromTimeStamp2];
        
        return qyParm_headerView;
    }else{
        UICollectionReusableView *qyParm_headerView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:kHMD("qyParm_headerReuseId2") forIndexPath:indexPath];

        
        if (![qyParm_headerView viewWithTag:888]) {
            UIImageView *img1 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
                corner.fillColor = [kWhiteColor colorWithAlphaComponent:0.05];
                corner.radius = QQRadiusMake(0,0,kScaleWidth(12), kScaleWidth(12));
            } size:CGSizeMake(kScaleWidth(351), kScaleWidth(12))]];
            img1.tag = 888;
            [qyParm_headerView addSubview:img1];
            img1.whc_TopSpace(0).whc_CenterX(0);
        }
        
        return qyParm_headerView;
    }
}
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return self.giftdataArry.count;
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    WMiningRecordModel *model = self.giftdataArry[section];
    if (model.gift_list.count <3) {
        return 3;
    }
    NSInteger x = model.gift_list.count%3;
    if (x == 0) {
        return model.gift_list.count;
    }
    if (x == 2) {
        x = model.gift_list.count + 1;
    }else{
        x = model.gift_list.count + 2;
    }
    return x;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWMiningGetGfitColCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWMiningGetGfitColCell") forIndexPath:indexPath];

    cell.backgroundColor = [kWhiteColor colorWithAlphaComponent:0.05];
    cell.bgImg.image = kIMAGEMake(self.isDream?kHMD("miing_jop_gif2"):kHMD("miing_jop_gif1"));


    WMiningRecordModel *model2 = self.giftdataArry[indexPath.section];
    
    if (indexPath.row >= model2.gift_list.count) {
        cell.contentView.alpha = 0;
    }else{
        cell.contentView.alpha = 1;
        
        WNewGameGiftModel *model = model2.gift_list[indexPath.row];

    
        [cell.giftImg qyFunc_setImageWithUrl:model.gift_logo];
        cell.giftNameLab.text = [NSString stringWithFormat:@"%@x%@",model.gift_name,model.gift_number];

    }
    return cell;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kIMAGEMake(self.isDream?kHMD("mining_recordnull2"):kHMD("mining_recordnull1"));

}


@end

