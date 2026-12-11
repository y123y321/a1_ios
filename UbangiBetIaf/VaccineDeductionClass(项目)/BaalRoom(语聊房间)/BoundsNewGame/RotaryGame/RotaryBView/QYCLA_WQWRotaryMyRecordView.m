
#import "QYCLA_WQWRotaryMyRecordView.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_WQWRotaryGetGiftCell.h"
#import "QYCLA_WQWRotaryModel.h"


@interface QYCLA_WQWRotaryMyRecordView()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) UICollectionView *qyParm_collectionView;
@property(nonatomic, strong) NSArray *giftdataArry;

@end


@implementation QYCLA_WQWRotaryMyRecordView


- (instancetype)init
{
    self = [super initWithDream:false];
    if (self) {
        self.containerBGImg.image = [kHMD("rot_rule_bg") qyFunc_defaultCapInsetsResizableImage];

        [self.containerBackBtn setImage:kIMAGEMake(@"navigationbar_back_white") forState:UIControlStateNormal];
        self.containerTopImg.image = kIMAGEMake(kHMD("rot_rule_t3"));

        [self setupBUI];
        [self qyFunc_getData];
    }
    return self;
}


- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_rotaryGetRewardListPage:@{@"page":@"1",kHMD("pagesize"):@"100"} qySucHandler:^(id _Nonnull responseObject) {

        NSArray *arry = [NSArray yy_modelArrayWithClass:[QYCLA_WQWRotMyRecordModel class] json:[[responseObject objectForKey:@"list"] yy_modelToJSONString]];

        weakSelf.giftdataArry = arry;
        [weakSelf.qyParm_collectionView reloadData];
    } qyParm_endRefresh:^{
    } tableView:self.qyParm_collectionView];
}


- (void)setupBUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    CGFloat widh = floor((kScaleWidth(333))/4.0);
    layout.itemSize = CGSizeMake(widh, floor(kScaleWidth(90)));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, kScaleWidth(16), 0);
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_WQWRotaryGetGiftCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWRotaryGetGiftCell")];

    [collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("qyParm_headerReuseId")];


    collectionView.emptyDataSetSource = self;

    [self.containerView addSubview:collectionView];
    self.qyParm_collectionView = collectionView;
    collectionView.whc_TopSpaceToView(20, self.containerTopImg).whc_CenterX(0).whc_Width(widh*4).whc_BottomSpace(0);
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(self.width, kScaleWidth(34));
}


- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath{
    if ([kind isEqualToString:UICollectionElementKindSectionHeader]) {

        UICollectionReusableView *qyParm_headerView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("qyParm_headerReuseId") forIndexPath:indexPath];


        if (![qyParm_headerView viewWithTag:888]) {
            UILabel *lab1 = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
            lab1.tag = 888;
            [qyParm_headerView addSubview:lab1];

            UILabel *lab2 = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
            lab2.tag = 33;
            [qyParm_headerView addSubview:lab2];
            UILabel *lab22 = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
            lab22.tag = 55;
            [qyParm_headerView addSubview:lab22];
            
            
            lab1.whc_LeftSpace(0).whc_CenterY(0);
            lab2.whc_CenterX(0).whc_CenterY(0);
            lab22.whc_RightSpace(0).whc_CenterY(0);

        }
        UILabel *lab1 = [qyParm_headerView viewWithTag:888];
        UILabel *lab2 = [qyParm_headerView viewWithTag:33];
        UILabel *lab22 = [qyParm_headerView viewWithTag:55];
        QYCLA_WQWRotMyRecordModel *model = self.giftdataArry[indexPath.section];
        lab1.text = kstrForMat(model.turntable_start_coupon, @"张抽奖券");
        lab2.text = model.category;
        lab22.text = model.show_time;
        

        return qyParm_headerView;
    }else{
        return nil;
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
    QYCLA_WQWRotMyRecordModel *model = self.giftdataArry[section];
    if (model.turntable_start_result.count <4) {
        return 4;
    }
    NSInteger x = model.turntable_start_result.count%4;
    if (x == 0) {
        return model.turntable_start_result.count;
    }
    if (x == 3) {
        x = model.turntable_start_result.count + 1;
    }else if (x == 2) {
        x = model.turntable_start_result.count + 2;
    }else{
        x = model.turntable_start_result.count + 3;
    }
    return x;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWRotaryGetGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWRotaryGetGiftCell") forIndexPath:indexPath];



    QYCLA_WQWRotMyRecordModel *model2 = self.giftdataArry[indexPath.section];

    if (indexPath.row >= model2.turntable_start_result.count) {
        cell.contentView.alpha = 0;
    }else{
        cell.contentView.alpha = 1;

        QYCLA_WQWRotTurntableGift *model = model2.turntable_start_result[indexPath.row];


        [cell.giftImg qyFunc_setImageWithUrl:model.user_turntable_extra_icon];
        cell.giftNameLab.text = [NSString stringWithFormat:@"%@*%@",model.user_turntable_extra_name,model.user_turntable_extra_number];

    }
    return cell;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListImage;
}
- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    return [QYCLA_YZEGlobalTool qyFunc_markString:@"空空如也" color:kBlue2Color font:kGlobelRegularFont(14)];
}


- (void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath{


    CGFloat radius = kScaleWidth(15);
    cell.backgroundColor = UIColor.clearColor;
    CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
    CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
    CGRect bounds = CGRectInset(cell.bounds, 0, 0);
    NSInteger rowNum = [collectionView numberOfItemsInSection:indexPath.section];
    UIBezierPath *bezierPath = nil;
    NSInteger rows = floor(rowNum/4.0);
    UIRectCorner corners = -1;
    if (rows == 1) {
        if (indexPath.row == 0) {
            corners = (UIRectCornerTopLeft|UIRectCornerBottomLeft);
        }else if (indexPath.row == 3){
            corners = (UIRectCornerTopRight|UIRectCornerBottomRight);
        }
    }else{
        if (indexPath.row == 0) {
            corners = (UIRectCornerTopLeft);

        } else if (indexPath.row == 3){
            corners = (UIRectCornerTopRight);
        } else if (indexPath.row == rowNum - 1) {
            corners = (UIRectCornerBottomRight);
        } else if (rows *4 -4 == indexPath.row){
            corners = (UIRectCornerBottomLeft);
        }
    }

    
    if (corners == -1) {
        bezierPath = [UIBezierPath bezierPathWithRect:bounds];
    }else{
        bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                           byRoundingCorners:(corners)
                                                 cornerRadii:CGSizeMake(radius, radius)];
    }


    normalLayer.path = bezierPath.CGPath;
    selectLayer.path = bezierPath.CGPath;


    UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
    normalLayer.fillColor = kColor(0x3A39CB).CGColor;
    [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    cell.backgroundView = nomarBgView;

}

@end
