
#import "QYCLA_LiveFansMainView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_FansVM.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_LiveFansRankView.h"
#import "QYCLA_EggInstructionView.h"
#import "QYCLA_LiveFansteamSignCell.h"
#import "QYCLA_WSLWaterFlowLayout.h"
#import <LEEAlert.h>


@interface QYCLA_LiveFansMainView ()<UIGestureRecognizerDelegate,UICollectionViewDataSource,UICollectionViewDelegate,WSLWaterFlowLayoutDelegate>
@property(nonatomic, copy) NSString *userID;
@property(nonatomic, strong) QYCLA_FansteamModel *detailModel;

@property (nonatomic, weak) UIView *containerView;
@property(nonatomic, weak) QYCLA_BUserImageView *userIcon;
@property(nonatomic, weak) UIButton *countBnt;
@property(nonatomic, weak) UILabel *nameLab;


@property(nonatomic, weak) UIView *baseView;
@property(nonatomic, weak) QYCLA_GradientButton *joinBtn;
@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSMutableArray *dataArray;
@property(nonatomic, strong) WQWFansteamSignModel *signModel;

@end

@implementation QYCLA_LiveFansMainView
- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}
- (void)qyFunc_addGesture {
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}



- (void)qyFunc_showView {
    
   
    self.hidden = NO;
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.1);
        
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        self.hidden = YES;
        
       
    }];
}


-(void)layoutSubviews {
    [super layoutSubviews];
    


}


- (void)qyFunc_setUpView {
    

    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(280);
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *bgImg = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(kScaleWidth(8), kScaleWidth(8), 0, 0);
        corner.fillColor =  kRGBColor(0x020420, 1);
    } size:CGSizeMake(200, 200)]];
    [containerView addSubview:bgImg];
    [bgImg whc_AutoSize:0 top:0 right:0 bottom:0];
    bgImg.contentMode = UIViewContentModeScaleToFill;

    
    
    QYCLA_BUserImageView *useImG = [QYCLA_BUserImageView new];
    useImG.contentMode = UIViewContentModeScaleAspectFill;

    self.userIcon = useImG;
    [containerView addSubview:useImG];
    useImG.whc_CenterX(0).whc_Size(kScaleWidth(58), kScaleWidth(58)).whc_TopSpace(-kScaleWidth(29));
    kCornerViewBorderRadius(useImG, kScaleWidth(29), 2, kColor(0x2B273A));
    
    
    UIButton *leftBn = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:kHMD("  0")];

    [leftBn setImage:kIMAGEMake(kHMD("people_dark")) forState:UIControlStateNormal];

    [leftBn addTarget:self action:@selector(qyFunc_eggRecord) forControlEvents:UIControlEventTouchUpInside];
    UIButton *righBnt = [UIButton new];
    [righBnt setImage:kIMAGEMake(kHMD("wenh_dark")) forState:UIControlStateNormal];

    [righBnt addTarget:self action:@selector(qyFunc_clickrule) forControlEvents:UIControlEventTouchUpInside];
    self.countBnt = leftBn;
    [leftBn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    [righBnt setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    UILabel *titLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(14)];
    self.nameLab = titLab;

    UIImageView *leftImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("fansteam_title_bg"))];

     
    
    [containerView addSubview:leftBn];
    [containerView addSubview:righBnt];
    [containerView addSubview:titLab];
    [containerView addSubview:leftImg];

    leftBn.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    righBnt.whc_RightSpace(kMargin16).whc_TopSpace(kMargin16);
    titLab.whc_TopSpace(kScaleWidth(47)).whc_CenterX(0);
    leftImg.whc_TopSpaceToView(kMargin16, titLab).whc_CenterX(0);
    
    
    UIView *cenview = [UIView new];
    self.baseView = cenview;
    [containerView addSubview:cenview];
    
    NSArray *imgARR = @[kHMD("fansteam_tq1"),kHMD("fansteam_tq2"),kHMD("fansteam_tq3"),kHMD("fansteam_tq4")];

    NSArray *titARR = @[@"粉丝铭牌",@"陪伴礼包",@"进房特效",@"粉团礼物"];
    CGFloat wid = kWidth / 4;
    for (int i = 0; i<imgARR.count; i++) {
        UIImageView *im1 = [[UIImageView alloc]initWithImage:kIMAGEMake(imgARR[i])];
        UILabel *lab123 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(12)];
        lab123.textAlignment = NSTextAlignmentCenter;
        lab123.text = titARR[i];
        [cenview addSubview:im1];
        [cenview addSubview:lab123];
        lab123.whc_LeftSpace(wid * i).whc_BottomSpace(0).whc_Width(wid);
        im1.whc_CenterXToView(0, lab123).whc_CenterY(-20);
    }
    cenview.whc_TopSpaceToView(kScaleWidth(32), leftImg).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(90));
    
    
    QYCLA_GradientButton *qyParm_goButton = [[QYCLA_GradientButton alloc] init];
    qyParm_goButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_goButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_goButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_goButton.titleLabel.font = kGlobelMediumFont(14);
    [self.containerView addSubview:qyParm_goButton];
    qyParm_goButton.whc_Size(kScaleWidth(240), 40).whc_CenterX(0);
    qyParm_goButton.layer.cornerRadius = 20;
    qyParm_goButton.layer.masksToBounds = true;
    qyParm_goButton.hidden = true;
    self.joinBtn = qyParm_goButton;
    
    QYCLA_WSLWaterFlowLayout *layout = [[QYCLA_WSLWaterFlowLayout alloc] init];
    layout.delegate = self;
    layout.qyParm_flowLayoutStyle = WSLWaterFlowVerticalEqualHeight;

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsVerticalScrollIndicator = NO;
    [collectionView registerClass:[QYCLA_LiveFansteamSignCell class] forCellWithReuseIdentifier:kHMD("TTXQCLSA_LiveFansteamSignCell")];

    collectionView.scrollEnabled = false;
    collectionView.backgroundColor = [UIColor clearColor];
    self.collectionView = collectionView;
    [containerView addSubview:collectionView];
    collectionView.whc_TopSpaceEqualView(cenview).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(200 + 18));
    collectionView.hidden = true;
}



- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_FansVM getFansInfoSuc:@{kHMD("to_user_id"):self.userID} qySucHandler:^(id  _Nonnull result) {

        QYCLA_FansteamModel *model = [QYCLA_FansteamModel yy_modelWithDictionary:result[@"d"]];


        weakSelf.detailModel = model;
        [weakSelf updateView];
    } qyParm_endRefresh:^{
        
    } tableView:nil];
}

- (void)setBaseModel:(QYCLA_VoiceRoomBaseModel *)baseModel{
    _baseModel = baseModel;
    [self.userIcon qyFunc_setImageWithUrl:baseModel.room_owner_info.user_avatar];
    self.userID = baseModel.room_owner_info.user_id;
    [self qyFunc_getData];
}

- (void)qyFunc_setIconandId:(NSString *)avatar userid:(NSString *)userid{
    [self.userIcon qyFunc_setImageWithUrl:avatar];
    self.userID = userid;
    [self qyFunc_getData];
}

- (void)updateView {
    [self.countBnt setTitle:kstrForMat(@"  ", @(self.detailModel.group_info.fans_total_number).stringValue) forState:UIControlStateNormal];


    
    
    if ([self.userID isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return;;
    }
    WQWFansteamInfoModel *model = self.detailModel.group_info;
    
    if ([model.my_exists_flg isEqualToString:@"N"]) {


        [self.joinBtn setTitle:[NSString stringWithFormat:@"加入粉丝团(%@%@)",@(model.join_need_coin).stringValue,kCoinName] forState:UIControlStateNormal];
        [self.joinBtn addTarget:self action:@selector(qyFunc_joinFans) forControlEvents:UIControlEventTouchUpInside];
        self.joinBtn.whc_TopSpaceToView(36, self.baseView);
        self.containerView.height = kScaleWidth(365);
        self.joinBtn.hidden = false;
        self.collectionView.hidden = true;
    }else{
        self.joinBtn.whc_TopSpaceToView(36, self.collectionView);
        self.containerView.height = kScaleWidth(425);
        self.joinBtn.hidden = false;
        self.baseView.hidden = true;
        self.collectionView.hidden = false;
        [self.joinBtn addTarget:self action:@selector(qyFunc_signClick:) forControlEvents:UIControlEventTouchUpInside];
        [self qyFunc_getSignData];
    }
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

- (void)qyFunc_getSignData {
    [self.joinBtn setTitle:@"签到" forState:UIControlStateNormal];
    MJWeakSelf
    [QYCLA_FansVM fansSignInInfoSuc:self.userID qySucHandler:^(id  _Nonnull result) {
        WQWFansteamSignModel *model = [WQWFansteamSignModel yy_modelWithDictionary:result[@"d"]];


        weakSelf.dataArray = model.list.mutableCopy;
        weakSelf.signModel = model;
        [weakSelf.collectionView reloadData];
        if ([model.today_sign_flg isEqualToString:@"N"]) {


            if (model.sign_in_coin > 0) {
                [weakSelf.joinBtn setTitle:[NSString stringWithFormat:@"签到(%@%@)",@(model.sign_in_coin).stringValue,kCoinName] forState:UIControlStateNormal];
            }
        }else if ([model.need_sign_in isEqualToString:@"Y"]){


            NSString *str = @"补签";
            if (model.sign_in_coin > 0) {
                str = [str stringByAppendingString:[NSString stringWithFormat:@"(%@%@)",@(model.sign_in_coin).stringValue,kCoinName]];
            }
            [weakSelf.joinBtn setTitle:str forState:UIControlStateNormal];
        }else{
            [weakSelf.joinBtn setTitle:@"已签到" forState:UIControlStateNormal];
        }
    }];

}

- (void)qyFunc_joinFans {
    MJWeakSelf
    [QYCLA_FansVM joinFansSuc:self.userID qySucHandler:^(id  _Nonnull result) {
        [weakSelf qyFunc_hideView];
        if (weakSelf.hideBlock) {
            weakSelf.hideBlock();
        }
    }];
}

- (void)qyFunc_eggRecord {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];

    QYCLA_LiveFansRankView *totalView = [[QYCLA_LiveFansRankView alloc] initWithFrame:vc.view.bounds];
    [totalView setBaseModel:self.detailModel.group_info];
    [vc.view addSubview:totalView];
}

- (void)qyFunc_clickrule {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];

    QYCLA_EggInstructionView *totalView = [[QYCLA_EggInstructionView alloc] initWithFrame:vc.view.bounds];
    totalView.qyParm_isBlackWeb = true;
    [totalView qyFunc_setInstructionUrl:[NSString stringWithFormat:@"%@%@",YZEShowUrl,self.detailModel.fans_group_desc_url]];
    [vc.view addSubview:totalView];
}


- (void)qyFunc_signClick:(UIButton *)sender {
    NSMutableDictionary *dic = @{kHMD("to_user_id"):self.userID}.mutableCopy;

    if ([self.signModel.today_sign_flg isEqualToString:@"N"]) {


        [dic setObject:@"N" forKey:kHMD("pay_flg")];


    }else if ([self.signModel.need_sign_in isEqualToString:@"Y"]){


        [dic setObject:@"Y" forKey:kHMD("pay_flg")];


    }else{
        return;
    }
    MJWeakSelf
    [QYCLA_FansVM fansAddSignInSuccessHandler:dic qySucHandler:^(id  _Nonnull result) {
        [weakSelf qyFunc_getSignData];
        WQWFansteamSignGiftModel *model = [WQWFansteamSignGiftModel yy_modelWithDictionary:result[@"d"]];


        UIView *cusvIEW = [UIView new];
        cusvIEW.size = CGSizeMake(kScaleWidth(148), kScaleWidth(148));
        UIImageView *img  = [UIImageView new];
        [img qyFunc_setImageWithUrl:model.gift_logo];
        UILabel *lab = [UILabel new];
        lab.numberOfLines = 0;
        NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@*%@",model.gift_name,@(model.gift_number).stringValue] color:kTitleColor222 font:kGlobelMediumFont(13)];
        [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"\n礼物已放入背包" color:kTitleColor999 font:kGlobelRegularFont(12)]];
        attr1.yy_lineSpacing = 7;
        attr1.yy_alignment = NSTextAlignmentCenter;
        lab.attributedText = attr1;
        [cusvIEW addSubview:img];
        [cusvIEW addSubview:lab];
        img.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_CenterX(0).whc_TopSpace(kMargin16);
        lab.whc_TopSpaceToView(10, img).whc_CenterX(0);
        LEEAlert.alert.config.LeeAddCustomView(^(LEECustomView * _Nonnull custom) {
            custom.view = cusvIEW;
        })
        .LeeClickBackgroundClose(true)
        .LeeCornerRadius(kScaleWidth(18))
        .LeeShow();
    }];
}




- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_LiveFansteamSignCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("TTXQCLSA_LiveFansteamSignCell") forIndexPath:indexPath];

    cell.qyParm_bgImageView.image = kIMAGEMake(kHMD("fansteam_sign_bg"));

    if (self.dataArray.count-1 == indexPath.row) {
        cell.qyParm_bgImageView.image = kIMAGEMake(kHMD("fansteam_sign_bg7"));

    }
    [cell cellsetModel:self.dataArray[indexPath.row] :self.signModel.today_index];
    return cell;
}


- (CGSize)waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.dataArray.count-1 == indexPath.row) {
        return CGSizeMake(kScaleWidth(160 + 15), kScaleWidth(100 +8));
    }
    return CGSizeMake(kScaleWidth(68 + 15), kScaleWidth(100 + 8));
}

-(CGFloat)columnMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return kScaleWidth(7);
}
- (CGFloat)rowMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return 0;
}



- (NSMutableArray *)dataArray{
    if (!_dataArray) {
        _dataArray = @[].mutableCopy;
    }
    return _dataArray;
}


@end
