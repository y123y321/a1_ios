
#import "QYCLA_WSummonEarsVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SVGPas.h"
#import "WSkillHomeModel.h"
#import "QYCLA_WSumSelectVC.h"
#import "QYCLA_NavigationController.h"
#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_WSumCardCell.h"
#import "QYCLA_CenterFlowLayout.h"

#import "QYCLA_WaterWaveView.h"


@interface QYCLA_WSummonEarsVC ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property(nonatomic, strong) WSkillCallEaysModel *callModel;

@property(nonatomic, strong) SVGAPlayer *contPlayer;
@property(nonatomic, weak) UILabel *topLab;
@property(nonatomic, weak) UILabel *topLab2;
@property(nonatomic, weak) UILabel *topLab3;
@property(nonatomic, weak) UIButton *againBtn;


@property(nonatomic, strong) WSkillCallWaitModel *payModel;
@property (nonatomic,strong) YYTimer *orderTimer;

@property(nonatomic, strong) NSMutableArray *acceptArray;

@property(nonatomic, strong) UICollectionView *topCollect;
@property(nonatomic, strong) UICollectionView *centCollect;

@end

@implementation QYCLA_WSummonEarsVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.acceptArray = @[].mutableCopy;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(acceptOrder:) name:kpConst_Accept_Order object:nil];

    
    [self setupView];
    [self initData];
}



- (void)acceptOrder:(NSNotification *)noti {
    
    if (self.acceptArray.count == 0) {
        [self playSvga:kHMD("svga_ear_call_star")];

        [self.view bringSubviewToFront:self.contPlayer];
        UIImageView *img1 = [self.view viewWithTag:7766];
        
        self.topLab2.whc_ClearLayoutAttr();

        [UIView animateWithDuration:0.2 animations:^{
            self.topLab.text = @"已为你成功召唤到小耳朵";
            self.topLab.whc_TopSpace(kStatusBarHeight + kScaleWidth(10));

            self.topLab3.alpha = 1;
            self.topLab2.hidden = true;
            self.topLab3.text = self.topLab2.text;

            [self.view layoutIfNeeded];
            
            [img1 setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
                graColor.type = QQGradualChangeTypeUpToDown;
                graColor.fromColor = kColor(0xFFEFFF);
                graColor.toColor = kColor(0xEFCEFF);
            } size:CGSizeMake(kWidth, kHeight) cornerRadius:QQRadiusZero]];
        }];
        
    }
    NSDictionary *data = noti.userInfo;
    YZEHomePageBaseSkillListModel *model = [YZEHomePageBaseSkillListModel yy_modelWithDictionary:data];
    
    [self.acceptArray addObject:model];
    [self.topCollect reloadData];
    [self.centCollect reloadData];


}


- (void)initData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_CallReadyReleaseOrder:@{} qySucHandler:^(id  _Nonnull responseObject) {
        WSkillCallEaysModel *model = [WSkillCallEaysModel yy_modelWithDictionary:responseObject];
        weakSelf.callModel = model;
        [weakSelf showSelecVC];
    }];
}

- (void)showSelecVC {
    QYCLA_WSumSelectVC *vc = [QYCLA_WSumSelectVC new];
    QYCLA_NavigationController *navi = [QYCLA_NavigationController rootVC:vc];
    vc.model = self.callModel;
    [self presentPanModal:navi];
    
    MJWeakSelf
    [vc setDissMiss:^(BOOL close, WSkillCallWaitModel * _Nonnull model) {
        if (close) {
            if (model == nil && weakSelf.payModel == nil) {
                [weakSelf dismissViewControllerAnimated:true completion:nil];
                return;
            }
        }
        if (model != nil) {
            weakSelf.payModel = model;
            [weakSelf refreshView];
        }
    }];

}

- (void)refreshView {
    [self playSvga:kHMD("svga_ear_calling")];

    self.againBtn.hidden = true;
    self.topLab.text = @"正在为你召唤小耳朵";
    self.orderTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(refreshTime) repeats:true];
}

- (void)endTime {
    [self.orderTimer invalidate];
    self.orderTimer = nil;
}



- (void)refreshTime {
    NSInteger seconds = self.payModel.wait_accept_duration;

    if (seconds <= 0) {
        if (self.acceptArray.count > 0) {
            seconds = self.payModel.wait_confirm_duration;
            if (seconds <= 0) {
                [self endTime];
                [self showSheet:false];
                return;;
            }else{
                self.payModel.wait_confirm_duration --;
            }
        }else{
            self.topLab.text = @"小耳朵在来的路上跑丢了";
            self.topLab2.text = @"(ˉ▽ˉ；)...";
            self.againBtn.hidden = false;
            [self endTime];
            [self playSvga:kHMD("svga_ear_call_fail")];

            return;
        }
    }else{
        self.payModel.wait_accept_duration --;
    }

    
    NSInteger minute = seconds/60;
    NSInteger second = seconds%60;

    NSString *time = @"";

    if (minute > 9) {
        time = @(minute).stringValue;
    }else{
        time = kstrForMat(@"0", @(minute).stringValue);

    }
    time = [time stringByAppendingString:@"："];

    if (second > 9) {
        time = [time stringByAppendingString:@(second).stringValue];
    }else{
        time = [time stringByAppendingString:kstrForMat(@"0", @(second).stringValue)];

    }
    time = kstrForMat(@"倒计时", time);
    
    if (self.topLab2.hidden) {
        self.topLab3.text = time;
    }else{
        self.topLab2.text = time;
    }
    
}

- (void)closeClick {
    if (self.orderTimer) {
        [self showSheet:true];
    }else{
        [self dismissViewControllerAnimated:true completion:nil];
    }
}

- (void)touchEndOrder {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_CallCancelReleaseOrderWithParameters:@{kHMD("release_order_id"):self.payModel.user_release_order_id} qySucHandler:^(id  _Nonnull responseObject) {

        [weakSelf endTime];
        [weakSelf dismissViewControllerAnimated:true completion:nil];
    }];
}

- (void)playSvga:(NSString *)str {
    MJWeakSelf
    [KKPSVG playByName2:str completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        weakSelf.contPlayer.videoItem = videoItem;
        [weakSelf.contPlayer startAnimation];
    }];
}

- (void)showSheet:(BOOL)isLeft {
    UIView *showWaitView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(300)+40)];
    UIImageView *cenImg = [UIImageView qyFunc_markImageByName:isLeft?@"live_main_list_null":kHMD("live_main_list_null")];

    [showWaitView addSubview:cenImg];
    cenImg.whc_SizeWH(kScaleWidth(118)).whc_CenterX(0).whc_TopSpace(kScaleWidth(40));
    
    
    NSArray *arr1 = @[@"小耳朵正在来的路上了",@"\n\n再等等吧~"];
    if (!isLeft) {
        arr1 = @[@"小耳朵已经等很久啦，下次别放鸽子了哦~",@"\n\n本次订单金额已退回钱包"];
    }
    UILabel *lab1 = [UILabel new];
    lab1.textAlignment = NSTextAlignmentCenter;
    lab1.numberOfLines = 0;
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:arr1[0] color:kTitleColor222 font:kGlobelMediumFont(16)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:arr1[1] color:kTitleColor999 font:kGlobelRegularFont(12)]];
    lab1.attributedText = att1;
    [showWaitView addSubview:lab1];
    lab1.whc_CenterX(0).whc_TopSpaceToView(kMargin16, cenImg);
    
    
    UIButton *lefBtn2 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:isLeft?@"再等等":@"我知道了"];
    [showWaitView addSubview:lefBtn2];
    lefBtn2.layer.cornerRadius = 20;
    lefBtn2.backgroundColor = kThemeColor;

    MJWeakSelf
    [lefBtn2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
        if (!isLeft) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf endTime];
                [weakSelf dismissViewControllerAnimated:true completion:nil];
            });
        }
    }];

    if (isLeft) {
        UIButton *lefBtn = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(14) title:@"取消召唤"];
        [showWaitView addSubview:lefBtn];
        kCornerViewBorderRadius(lefBtn, 20, 1, kThemeColor);
        [lefBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf touchEndOrder];
            });
            [QYCLA_YZEGlobalTool qyFunc_closeLee];
        }];
        
        
        lefBtn.whc_Size(kScaleWidth(130), 40).whc_LeftSpace(kScaleWidth(40)).whc_TopSpace(kScaleWidth(255));
        lefBtn2.whc_SizeEqualView(lefBtn).whc_RightSpace(kScaleWidth(40)).whc_TopSpaceEqualView(lefBtn);
        
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:showWaitView];

    }else{
        lefBtn2.whc_Size(kScaleWidth(240), 40).whc_CenterX(0).whc_TopSpace(kScaleWidth(255));
        
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:showWaitView isClickClose:false];
    }
}

- (void)setupView {
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("sum_bg")) qyFunc_defaultCapInsetsResizableImage]];

    img1.tag = 7766;
    [self.view addSubview:img1];
    [img1 whc_AutoSize:0 top:0 right:0 bottom:0];
    
    

    
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("quick_icon_close")) forState:UIControlStateNormal];

    [but setEnlargeEdgeWithTop:30 right:30 bottom:30 left:30];
    [but addTarget:self action:@selector(closeClick) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:but];
    but.whc_RightSpace(kMargin16).whc_SizeWH(kScaleWidth(24)).whc_TopSpace(kStatusBarHeight + kScaleWidth(10));


    SVGAPlayer *svgplayer = [SVGAPlayer new];
    svgplayer.userInteractionEnabled = false;
    [self.view addSubview:svgplayer];
    [svgplayer whc_AutoSize:0 top:kStatusBarHeight right:0 bottom:0];
    self.contPlayer = svgplayer;
    
    [self playSvga:kHMD("svga_ear_calling")];

    
    UILabel *lab12 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(18)];
    [self.view addSubview:lab12];
    
    UILabel *lab122 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    [self.view addSubview:lab122];

    self.topLab = lab12;
    self.topLab2 = lab122;
    lab12.whc_CenterX(0).whc_TopSpace(kNavigationBarHeight + kScaleWidth(410));
    lab122.whc_CenterX(0).whc_TopSpaceToView(8, lab12);
    
    UILabel *lab1223 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    [self.view addSubview:lab1223];
    self.topLab3 = lab1223;
    lab1223.alpha = 0;
    self.topLab3.whc_RightSpace(kScaleWidth(24)).whc_TopSpace(kNavigationBarHeight + kScaleWidth(22));

    
    UIButton *againBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"再试试"];
    [againBtn setBackgroundColor:kThemeColor];
    againBtn.layer.cornerRadius = 20;
    [self.view addSubview:againBtn];
    againBtn.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(50), lab122).whc_Size(240, 40);
    againBtn.hidden = true;
    self.againBtn = againBtn;
    [againBtn addTarget:self action:@selector(showSelecVC) forControlEvents:UIControlEventTouchUpInside];
    
    
    [self.view addSubview:self.topCollect];
    self.topCollect.whc_CenterYToView(0, lab1223).whc_LeftSpace(0).whc_Height(kScaleWidth(37)).whc_RightSpaceToView(20, lab1223);
    
    [self.view addSubview:self.centCollect];
    self.centCollect.whc_CenterX(0).whc_TopSpaceToView(kMargin16, self.topCollect).whc_Width(kWidth).whc_Height(kScaleWidth(465));

}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.acceptArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEHomePageBaseSkillListModel *model = self.acceptArray[indexPath.item];

    if (collectionView == self.topCollect) {
        QYCLA_WSumTopCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell") forIndexPath:indexPath];

        
        [cell cellSetModel:model];
        
        return cell;
    }
    
    QYCLA_WSumCardCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell2") forIndexPath:indexPath];

    
    [cell cellSetModel:model];

    MJWeakSelf
    [cell setChooseUser:^(NSString * _Nonnull technician_user_id) {
        [QYCLA_CommonRequestManager qyFunc_CallConfirmAcceptOrderUserWithParameters:@{kHMD("release_order_id"):weakSelf.payModel.user_release_order_id,kHMD("technician_user_id"):technician_user_id} qySucHandler:^(id  _Nonnull responseObject) {

            [weakSelf endTime];
            [weakSelf dismissViewControllerAnimated:true completion:^{
                [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:model.user_id];
            }];
        }];

    }];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    if (collectionView == self.topCollect) {
        
        [self.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:indexPath.item inSection:0] atScrollPosition:(UICollectionViewScrollPositionNone) animated:true];
    }
}


- (void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.row != self.acceptArray.count -1) {
        return;
    }
    if (collectionView == self.centCollect) {
        return;;
    }
        cell.transform = CGAffineTransformTranslate(cell.transform, kWidth/2, 0);
    cell.alpha = 0.0;
    [UIView animateWithDuration:0.7 animations:^{
        cell.transform = CGAffineTransformIdentity;
        cell.alpha = 1.0;
    } completion:^(BOOL finished) {
    }];
}


- (void)dealloc{
    [self endTime];
    kRemove_Observer(self);
    kLog(@"销毁1111111");
}


- (UICollectionView *)topCollect{
    if (!_topCollect) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(kScaleWidth(36), kScaleWidth(36));
        layout.minimumLineSpacing = kScaleWidth(16);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(30), 0, 0);
        [collectionView registerClass:[QYCLA_WSumTopCell class] forCellWithReuseIdentifier:kHMD("cell")];


        _topCollect = collectionView;
    }
    return _topCollect;
}

- (UICollectionView *)centCollect{
    if (!_centCollect) {
        QYCLA_CenterFlowLayout *layout = [QYCLA_CenterFlowLayout new];
        layout.itemSize = CGSizeMake(kScaleWidth(327), kScaleWidth(462));
        layout.minimumLineSpacing = kScaleWidth(12);


        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.pagingEnabled = true;

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(24), 0, kScaleWidth(24));
        [collectionView registerClass:[QYCLA_WSumCardCell class] forCellWithReuseIdentifier:kHMD("cell2")];

        collectionView.clipsToBounds = false;
        _centCollect = collectionView;
    
    }
    return _centCollect;
}



- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    if (scrollView == self.centCollect) {
        NSArray *arr1 = self.centCollect.visibleCells;
        if (arr1.count > 0) {
            NSIndexPath *index = [self.centCollect indexPathForCell:arr1[0]];
            CGFloat x = index.item * kScaleWidth(327+36);
            if (scrollView.contentOffset.x > x) {
            }else{
                if (scrollView.contentOffset.x >= 0) {
                    [scrollView setContentOffset:CGPointMake(scrollView.contentOffset.x-kScaleWidth(24), 0) animated:true];
                }
            }
        }
    }
}

@end
