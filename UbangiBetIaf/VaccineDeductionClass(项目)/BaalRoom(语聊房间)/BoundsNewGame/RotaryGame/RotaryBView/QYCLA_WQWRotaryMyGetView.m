
#import "QYCLA_WQWRotaryMyGetView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryGetGiftCell.h"
#import "QYCLA_WQWRotaryModel.h"

@interface QYCLA_WQWRotaryMyGetView()<UIGestureRecognizerDelegate,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic, weak) UIView *containerView;


@property (nonatomic, strong) UICollectionView *qyParm_collectionView;

@end

@implementation QYCLA_WQWRotaryMyGetView

- (void)qyFunc_addGesture {
    MJWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_addGesture];
        [self qyFunc_setupUI];
        MJWeakSelf
        [UIView animateWithDuration:0.3 animations:^{
            weakSelf.containerView.alpha = 1;
            weakSelf.backgroundColor = kRGBColor(0x000000, 0.8);
        }];
    }
    return self;
}


- (void)setGiftdataArry:(NSArray *)giftdataArry{
    _giftdataArry = giftdataArry;
    if (giftdataArry.count == 1) {
        self.containerView.whc_Height(kScaleWidth(260));
        [self.containerView viewWithTag:77777].hidden = false;
    }else if(giftdataArry.count <= 4){
        self.containerView.whc_Height(kScaleWidth(280));
    }
    [self.qyParm_collectionView reloadData];
}


- (void)qyFunc_setupUI {
    UIView *conView = [UIView new];
    conView.alpha = 0;
    
    MJWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    [conView addGestureRecognizer:tap];
    
    [self addSubview:conView];
    self.containerView = conView;
    UIImageView *topImg = [UIImageView qyFunc_markImageByName:kHMD("rot_rule_get1")];

    [conView addSubview:topImg];
    topImg.whc_CenterX(0).whc_TopSpace(5).whc_Size(kScaleWidth(200), kScaleWidth(30));

    self.containerView.whc_Size(kScaleWidth(280), kScaleWidth(360)).whc_Center(0, 0);
    
    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("rot_rule_getlig")];

    [self.containerView addSubview:img1];
    [self.containerView sendSubviewToBack:img1];
    img1.whc_SizeWH(kScaleWidth(260)).whc_Center(0, 0);
    [img1.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];

    img1.tag = 77777;
    img1.hidden = true;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(80), kScaleWidth(110));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = kScaleWidth(3);

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_WQWRotaryGetGiftCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWRotaryGetGiftCell")];

    [self.containerView addSubview:collectionView];
    self.qyParm_collectionView = collectionView;
    collectionView.whc_TopSpaceToView(8, topImg).whc_CenterX(0).whc_Width(kScaleWidth(250)).whc_BottomSpace(0);

    

}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.giftdataArry.count == 1) {
        return  CGSizeMake(kScaleWidth(250), kScaleWidth(160));
    }else if(self.giftdataArry.count <= 4){
        return  CGSizeMake(kScaleWidth(120), kScaleWidth(100));
    }
    return  CGSizeMake(kScaleWidth(80), kScaleWidth(100));
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}



- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.giftdataArry.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWRotaryGetGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWRotaryGetGiftCell") forIndexPath:indexPath];

    
    QYCLA_WQWRotTurntableGift *model = self.giftdataArry[indexPath.row];
    if (self.giftdataArry.count == 1) {
        cell.giftBgImg.hidden = true;
    }else{
        cell.giftBgImg.image = kIMAGEMake(kHMD("rot_rule_getbg"));

    }
    cell.giftNameLab.whc_TopSpaceToView(13, cell.giftImg);

    cell.giftNameLab.textColor = kBlue2Color;
    cell.giftNameLab.font = kGlobelRegularFont(12);
    [cell.giftImg qyFunc_setImageWithUrl:model.user_turntable_extra_icon];
    cell.giftNameLab.text = [NSString stringWithFormat:@"%@*%@",model.user_turntable_extra_name,model.user_turntable_extra_number];
    if (self.giftdataArry.count == 1) {
        cell.giftImg.whc_SizeWH(kScaleWidth(132));
    }
    return cell;
}



- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

@end
