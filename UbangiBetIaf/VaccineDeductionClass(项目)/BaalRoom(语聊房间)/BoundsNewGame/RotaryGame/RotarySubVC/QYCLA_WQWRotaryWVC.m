
#import "QYCLA_WQWRotaryWVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryModel.h"
#import "QYCLA_WQWRotaryBuyRaffleView.h"
#import "QYCLA_WQWRotaryDynamicDView.h"
#import "QYCLA_WQWRotaryMyRecordView.h"
#import "QYCLA_WQWRotaryMyGetView.h"
#import "QYCLA_SVGPas.h"

@interface QYCLA_WQWRotaryWVC ()<CAAnimationDelegate>
@property(nonatomic, weak) WHC_StackView *stacView;
@property(nonatomic, weak) UILabel *topHeadNoticeLab;
@property(nonatomic, assign) NSInteger showIndex;


@property(nonatomic, weak) UILabel *cardCountLab;
@property(nonatomic, strong) NSArray *pointArray;

@property(nonatomic, assign) BOOL isShowGet;
@property(nonatomic, strong) NSArray *myrewordArray;

@property(nonatomic, strong) UIView *bggggView;
@end

@implementation QYCLA_WQWRotaryWVC

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupUI];
}

- (UIView *)bggggView{
    if (!_bggggView) {
        _bggggView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    }
    return _bggggView;
}

- (void)showGetView {
    self.isShowGet = false;
    if (self.myrewordArray && self.myrewordArray.count > 0) {
        QYCLA_WQWRotaryMyGetView *view = [[QYCLA_WQWRotaryMyGetView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        view.giftdataArry = self.myrewordArray;
        [QYCLA_YZEGlobalTool showCustomView:view];
    }
}

- (void)touchStart:(UIButton *)sender {
    NSArray *ar1 = @[@"1",@"10",@"30"];

    
    NSArray *countArr = ar1;
    if (!self.isS) {
        countArr = @[@"5",@"50",kHMD("150")];

    }
    NSString *numb = ar1[(sender.tag-1)];
    NSString *count = countArr[(sender.tag-1)];
    if (count.integerValue > self.infoModel.oUserStatProfile.user_turntable_coupon_number.integerValue) {
            [self showBuyView];
    }else{
        MJWeakSelf
        [QYCLA_CommonRequestManager qyFunc_rotaryStartCouponWithParameters:@{kHMD("number"):numb,@"category":self.isS?@"S":@"M"} qySucHandler:^(id  _Nonnull responseObject) {

            QYCLA_WQWRotaryStartBackModel *model = [QYCLA_WQWRotaryStartBackModel yy_modelWithDictionary:responseObject];
            
            weakSelf.infoModel.globalRewardCurrentTimes = @(model.newGlobalTimes).stringValue;
            weakSelf.infoModel.oUserStatProfile.user_turntable_coupon_number = model.user_turntable_coupon_number;
            [weakSelf refreshCount];
            [weakSelf refreshCenterCount];
            
            if (model.reward.count > 0) {
                weakSelf.myrewordArray = model.reward;
                QYCLA_WQWRotTurntableGift *gift = model.reward.lastObject;
                
                NSInteger sowINde = -1;
                for (NSInteger idxxx = 0; idxxx<weakSelf.infoModel.rewardList.count; idxxx++) {
                    if ([gift.index isEqualToString:@(idxxx).stringValue]) {
                        sowINde = idxxx;
                        break;
                    }
                }
                if (sowINde > -1) {
                    weakSelf.isShowGet = true;
                    NSArray *indexArr = @[@(0),@(1),@(2),@(3),@(9),@(4),@(8),@(7),@(6),@(5)];
                    NSInteger idx = ((NSNumber *)indexArr[sowINde]).integerValue;
                    [weakSelf showTurnAnim:idx];

                    [QYCLA_YZEGlobalTool showCustomView:weakSelf.bggggView];
                }else{
                    [weakSelf showGetView];
                }
            }
        }];
    }
}

- (void)touchCenterRot {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_rotaryShowGReward:@{@"category":self.isS?@"S":@"M"} qySucHandler:^(id _Nonnull response) {

        NSString *str = response[@"text"];

        NSArray *arr = [NSArray yy_modelArrayWithClass:[RotaryAjaxRewardModel class] json:[response[@"list"] yy_modelToJSONString]];

        QYCLA_WQWRotaryDynamicDView *instructionView = [[QYCLA_WQWRotaryDynamicDView alloc] init];
        instructionView.frame = CGRectMake(0, 0, kWidth, kHeight);
        [instructionView setDataText:str :arr :weakSelf.isS];
        [QYCLA_YZEGlobalTool showCustomView:instructionView];
    } qyParm_endRefresh:^{
    } tableView:nil];

}


- (void)showBuyView {
    QYCLA_WQWRotaryBuyRaffleView *view = [[QYCLA_WQWRotaryBuyRaffleView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    [view setSingePic:self.infoModel.singleCouponCoin];
    
    MJWeakSelf
    [view setClickExc:^(NSString * _Nonnull count) {
        [QYCLA_CommonRequestManager qyFunc_rotaryBuyCouponWithParameters:@{@"room_id":self.room_id,kHMD("number"):count} qySucHandler:^(id  _Nonnull responseObject) {

            [Toast showTipsViewWithString:@"购买成功"];
            NSString *user_coin = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"user_coin"]];
            QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
            userInfo.user_coin = user_coin;
            [QYCLA_UserDefaults qyFunc_storeUserModel:userInfo];
            NSString *hammer_number = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"turntable_coupon_number"]];
            if (weakSelf.qyParm_paySuccessHandler) {
                weakSelf.qyParm_paySuccessHandler(hammer_number);
            }
            weakSelf.infoModel.oUserStatProfile.user_turntable_coupon_number = hammer_number;
            [weakSelf refreshCount];
        }];
    }];
    [QYCLA_YZEGlobalTool showCustomView:view];
    
    
    

}

- (void)touchMyRecord {
    QYCLA_WQWRotaryMyRecordView *instructionView = [[QYCLA_WQWRotaryMyRecordView alloc] init];
    instructionView.frame = CGRectMake(0, 0, kWidth, kHeight);
    [QYCLA_YZEGlobalTool showCustomView:instructionView];
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_rotaryInfoWithParameters:@{@"category":self.isS?@"S":@"M"} qySucHandler:^(id  _Nonnull responseObject) {

        QYCLA_WQWRotaryInfoModel *model = [QYCLA_WQWRotaryInfoModel yy_modelWithDictionary:responseObject[@"d"]];

        weakSelf.infoModel = model;
        [weakSelf reloadView];
    }];
}

- (void)reloadView {
    MJWeakSelf
    [self.stacView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (obj.subviews.count > 0 ) {
            NSInteger idxxx = idx>4?idx-2:idx;
            if (weakSelf.infoModel.rewardList.count>idxxx) {
                UIImageView *img1 = obj.subviews[0];
                UILabel *lab1 = obj.subviews[1];
                
                QYCLA_WQWRotaryRewardList *model = weakSelf.infoModel.rewardList[idxxx];
                [img1 qyFunc_setImageWithUrl:model.turntable_detail_extra_icon];
                lab1.text = [NSString stringWithFormat:@"%@*%@",model.turntable_detail_extra_name,model.turntable_detail_extra_number] ;
            }
        }
    }];
    [self refreshCount];
    [self refreshCenterCount];
}

- (void)refreshCount {
    self.cardCountLab.text = [NSString stringWithFormat:@"抽奖券：%@张",self.infoModel.oUserStatProfile.user_turntable_coupon_number];
    if (self.infoModel.oUserStatProfile.user_turntable_coupon_number.integerValue > 999) {
        self.cardCountLab.text = kstrForMat(self.infoModel.oUserStatProfile.user_turntable_coupon_number, @"张");
    }

}
- (void)refreshCenterCount {
    UILabel *lab1 = [self.stacView viewWithTag:9999];
    lab1.text = [NSString stringWithFormat:@"%@抽/%@抽",self.infoModel.globalRewardCurrentTimes,self.infoModel.globalRewardMaxTimes];
    SDAnimatedImageView *sdcenAmni = [self.stacView viewWithTag:8888];
    
    sdcenAmni.whc_Width(kScaleWidth(50*self.infoModel.globalRewardCurrentTimes.floatValue/self.infoModel.globalRewardMaxTimes.floatValue + 10));
}


- (void)setRewardArray:(NSArray *)rewardArray{
    _rewardArray = rewardArray;
    if (rewardArray.count == 0) {
        self.topHeadNoticeLab.text = @"暂无中奖记录";
    }else{
        [self changgeTopLab];
    }
}

- (void)changgeTopLab {
    if (self.showIndex  >= self.rewardArray.count) {
        self.showIndex = 0;
    }
    RotaryRewardModel *model = self.rewardArray[self.showIndex];

    MJWeakSelf
    self.showIndex ++;
    [UIView transitionWithView:self.topHeadNoticeLab duration:0.3 options:UIViewAnimationOptionTransitionFlipFromTop animations:^{
        weakSelf.topHeadNoticeLab.text = model.show_value;
    } completion:^(BOOL finished) {
        [weakSelf performSelector:@selector(changgeTopLab) withObject:nil afterDelay:2.0];
    }];
}


- (void)setupUI {
    
    UIImageView *bgimg1231 = [UIImageView qyFunc_markImageByName:self.isS?kHMD("rot_bt1"):kHMD("rot_bt2")];

    [self.view addSubview:bgimg1231];
    [bgimg1231 whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIImageView *recodBgimg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kColor(0x2713A3);
        graColor.toColor = kColor(0x7949E7);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(236), kScaleWidth(24)) cornerRadius:QQRadiusZero]];
    recodBgimg.layer.cornerRadius = kScaleWidth(12);
    recodBgimg.layer.borderColor = kColor(0xA1FCFF).CGColor;
    recodBgimg.layer.borderWidth = 1.5;
    recodBgimg.layer.masksToBounds = true;
    [self.view addSubview:recodBgimg];

    UIButton *recodeBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(12) title:@"获奖记录"];
    [recodeBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        if (self.isS) {
            graColor.toColor = kColor(0x008EFF);
            graColor.fromColor = kColor(0x68E0CF);
        }else{
            graColor.toColor = kColor(0xB400FF);
            graColor.fromColor = kColor(0xE986DA);
        }
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(64), kScaleWidth(18)) cornerRadius:QQRadiusMakeSame(kScaleWidth(9))] forState:UIControlStateNormal];
    [self.view addSubview:recodeBtn];
    [recodeBtn addTarget:self action:@selector(touchMyRecord) forControlEvents:UIControlEventTouchUpInside];
    recodeBtn.whc_RightSpace(kScaleWidth(72)).whc_TopSpace(kScaleWidth(72));
    
    UIImageView *topNtc = [UIImageView qyFunc_markImageByName:kHMD("rot_top_ntc")];

    [self.view addSubview:topNtc];
    topNtc.whc_Size(kScaleWidth(9), kScaleWidth(12)).whc_LeftSpace(kScaleWidth(79)).whc_CenterYToView(0, recodeBtn);
    
    recodBgimg.whc_CenterYToView(0, recodeBtn).whc_CenterX(0);
    
    UILabel *topheaLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [recodBgimg addSubview:topheaLab];
    topheaLab.whc_CenterY(0).whc_LeftSpace(kScaleWidth(25)).whc_RightSpace(kScaleWidth(70));
    self.topHeadNoticeLab = topheaLab;

    
    WHC_StackView *btmsta = [WHC_StackView new];
    btmsta.whc_Column = 3;
    btmsta.whc_Orientation = All;
    btmsta.whc_SubViewWidth = kScaleWidth(114);
    btmsta.whc_SubViewHeight = kScaleWidth(52);
    btmsta.whc_HSpace = kScaleWidth(3);
    [self.view addSubview:btmsta];
    btmsta.whc_LeftSpace(kScaleWidth(13)).whc_RightSpace(kScaleWidth(13)).whc_BottomSpace(kScaleWidth(8)).whc_Height(kScaleWidth(52));
    for (int i = 0; i<3; i++) {
        UIButton *bt1 = [UIButton new];
        NSString *str1 = [NSString stringWithFormat:@"rot_bnt%@_%@",@(i+1).stringValue,self.isS?@"1":@"2"];
        [bt1 setBackgroundImage:kIMAGEMake(str1) forState:UIControlStateNormal];
        [btmsta addSubview:bt1];
        bt1.tag = i+1;
        [bt1 addTarget:self action:@selector(touchStart:) forControlEvents:UIControlEventTouchUpInside];
    }
    [btmsta whc_StartLayout];
    
    
    UIImageView *cadImg = [UIImageView qyFunc_markImageByName:kHMD("rot_my_cad")];

    [self.view addSubview:cadImg];
    
    UILabel *cardCountLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [self.view addSubview:cardCountLab];
    cardCountLab.text = @"抽奖券：0张";
    self.cardCountLab = cardCountLab;
    
    UIButton *buyBtn = [UIButton new];
    [buyBtn setBackgroundImage:kIMAGEMake(self.isS?kHMD("rot_buy1"):kHMD("rot_buy2")) forState:UIControlStateNormal];

    [buyBtn addTarget:self action:@selector(showBuyView) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:buyBtn];
    buyBtn.whc_Size(kScaleWidth(56), kScaleWidth(21)).whc_BottomSpace(kScaleWidth(83)).whc_RightSpace(kScaleWidth(98));
    
    cadImg.whc_CenterYToView(0, buyBtn).whc_LeftSpace(kScaleWidth(94)).whc_Size(kScaleWidth(30), kScaleWidth(26));
    cardCountLab.whc_CenterYToView(0, buyBtn).whc_LeftSpaceToView(2, cadImg).whc_RightSpaceToView(2, buyBtn);
    
    
    
    WHC_StackView *sta = [WHC_StackView new];
    sta.whc_Column = 4;
    sta.whc_Orientation = All;
    sta.whc_SubViewWidth = kScaleWidth(70);
    sta.whc_SubViewHeight = kScaleWidth(90);
    sta.whc_HSpace = kScaleWidth(5);
    sta.whc_VSpace = kScaleWidth(5);

    for (int i = 0; i<12; i++) {
        UIView *custView = [UIView new];
        if (i!=5 && i!=6) {
            UIImageView *img1 = [UIImageView qyFunc_markImageByName:self.isS?kHMD("rot_giftn1"):kHMD("rot_giftn2")];

            [custView addSubview:img1];
            [img1 whc_AutoSize:0 top:0 right:0 bottom:0];
        }
        [sta addSubview:custView];
    }
    [self.view addSubview:sta];
    sta.whc_Size(kScaleWidth(294), kScaleWidth(280)).whc_CenterX(0).whc_TopSpace(kScaleWidth(108));
    [sta whc_StartLayout];
    
    
    
    WHC_StackView *sta2 = [WHC_StackView new];
    sta2.whc_Column = 4;
    sta2.whc_Orientation = All;
    sta2.whc_SubViewWidth = kScaleWidth(70);
    sta2.whc_SubViewHeight = kScaleWidth(90);
    sta2.whc_HSpace = kScaleWidth(5);
    sta2.whc_VSpace = kScaleWidth(5);
    self.stacView = sta2;
    for (int i = 0; i<12; i++) {
        UIView *custView = [UIView new];
        if (i!=5 && i!=6) {
            UIImageView *giftIMG = [UIImageView new];
            [custView addSubview:giftIMG];
            giftIMG.whc_SizeWH(kScaleWidth(51)).whc_CenterX(0).whc_TopSpace(kScaleWidth(10));
            UILabel *gifLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
            [custView addSubview:gifLab];
            gifLab.textAlignment = NSTextAlignmentCenter;
            gifLab.whc_TopSpaceToView(kScaleWidth(6), giftIMG).whc_LeftSpace(3).whc_RightSpace(3);
            
            SVGAPlayer *plae = [SVGAPlayer new];
            plae.contentMode = UIViewContentModeScaleAspectFill;
            [custView addSubview:plae];
            plae.whc_SizeEqualView(giftIMG).whc_CenterToView(CGPointZero, giftIMG);
            plae.tag = 999999;
        }
        [sta2 addSubview:custView];
    }
    [self.view addSubview:sta2];
    sta2.whc_SizeEqualView(sta).whc_CenterToView(CGPointZero, sta);
    [sta2 whc_StartLayout];
    [KKPSVG play:kHMD("rot_star") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        for (UIView *view in sta2.subviews) {
            if (view.subviews.count > 0) {
                SVGAPlayer *plaview = [view viewWithTag:999999];
                plaview.videoItem = videoItem;
                [plaview startAnimation];
            }
        }
    }];

    UIImageView *bgCimg = [UIImageView qyFunc_markImageByName:self.isS? kHMD("rot_cet1"):kHMD("rot_cet2")];

    [sta2 addSubview:bgCimg];
    
    UIButton *cent = [UIButton new];
    [cent setBackgroundImage:kIMAGEMake(kHMD("rot_cet_g")) forState:UIControlStateNormal];

    [sta2 addSubview:cent];
    [cent addTarget:self action:@selector(touchCenterRot) forControlEvents:UIControlEventTouchUpInside];
    UILabel *centBLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(8)];
    centBLab.tag = 9999;
    [sta2 addSubview:centBLab];
    UIImageView *bgoCentt = [UIImageView qyFunc_markImageByName:kHMD("rot_cetBt")];

    
    SDAnimatedImageView *sdcenAmni = [SDAnimatedImageView new];
    sdcenAmni.layer.cornerRadius = kScaleWidth(2.5);
    sdcenAmni.layer.masksToBounds = true;
    sdcenAmni.contentMode = UIViewContentModeCenter;
    sdcenAmni.image = [SDAnimatedImage imageNamed:kHMD("centpross.gif")];

    [sta2 addSubview:bgoCentt];
    [sta2 addSubview:sdcenAmni];

    sdcenAmni.tag = 8888;

    bgCimg.whc_Size(kScaleWidth(145), kScaleWidth(90)).whc_Center(0, 0);
    cent.whc_Size(kScaleWidth(53), kScaleWidth(47)).whc_Center(0, -kScaleWidth(12));
    centBLab.whc_CenterX(0).whc_TopSpaceToView(3, cent);
    bgoCentt.whc_Size(kScaleWidth(63), kScaleWidth(8)).whc_CenterX(0).whc_TopSpaceToView(3, centBLab);
    sdcenAmni.whc_LeftSpaceEqualViewOffset(bgoCentt, kScaleWidth(1.5)).whc_CenterYToView(0, bgoCentt).whc_Height(kScaleWidth(5)).whc_Width(kScaleWidth(10));
    

    
    if (!self.isS) {
        SVGAPlayer *plae = [SVGAPlayer new];
        plae.contentMode = UIViewContentModeScaleAspectFit;
        [self.view addSubview:plae];
        SVGAPlayer *plae2 = [SVGAPlayer new];
        plae2.contentMode = UIViewContentModeScaleAspectFit;
        [self.view addSubview:plae2];
        plae2.transform = CGAffineTransformRotate(plae2.transform, M_PI);
        plae2.whc_Size(kScaleWidth(18), kScaleWidth(282)).whc_RightSpace(kScaleWidth(18)).whc_BottomSpace(kScaleWidth(120));
        plae.whc_SizeEqualView(plae2).whc_CenterYToView(0, plae2).whc_LeftSpace(kScaleWidth(18));
        
        [KKPSVG play:kHMD("rot_light") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

            plae.videoItem = videoItem;
            [plae startAnimation];
            plae2.videoItem = videoItem;
            [plae2 startAnimation];
        }];

    }
}


- (void)loadWaitAnima {
    
    if (![self.view viewWithTag:888]) {
        UIView *bgView = [UIView new];
        [self.view addSubview:bgView];
        bgView.tag = 888;
        bgView.whc_SizeEqualView(self.stacView).whc_CenterToView(CGPointZero, self.stacView);
        
        UIImageView *img123 = [UIImageView qyFunc_markImageByName:kHMD("rot_gifts1")];

        [bgView addSubview:img123];
        img123.frame = CGRectMake(0, 0, round(kScaleWidth(70)), round(kScaleWidth(90)));
        
        [self.view bringSubviewToFront:self.stacView];
    }
    UIImageView *img1 = [self.view viewWithTag:888].subviews[0];
    [img1.layer removeAllAnimations];
    
    
    
    NSArray *arr = @[];
    if (!self.pointArray) {
        NSMutableArray *array = [NSMutableArray new];
        NSArray *indexArr = @[@(0),@(1),@(2),@(3),@(7),@(11),@(10),@(9),@(8),@(4)];
        for (int i = 0; i<indexArr.count; i++) {
            NSInteger idx = ((NSNumber *)indexArr[i]).integerValue;
            UIView *view1 = self.stacView.subviews[idx];
            [array addObject:[NSValue valueWithCGPoint:[self ceilPoint:view1.frame.origin]]];
        }
        self.pointArray = array;
        arr = array;
    }else{
    }
    arr = self.pointArray;
    
    
    CAAnimationGroup *group = [self backAnimaG:1 pointArray:arr outPointArray:@[]];
    [img1.layer addAnimation:group forKey:kHMD("animation")];


}

- (NSInteger)backNowIndex {
    UIImageView *img1 = [self.view viewWithTag:888].subviews[0];
    CGRect imageViewCurrentRect = [[img1.layer presentationLayer]frame];
    CGPoint point5 = [self ceilPoint:imageViewCurrentRect.origin];
    int nowIndex = 0;
    for (int i = 0; i<self.pointArray.count; i++) {
        CGPoint pit = ((NSValue *)self.pointArray[i]).CGPointValue;
        if (CGPointEqualToPoint(pit, point5)) {
            nowIndex = i;
            break;;
        }
    }
    return nowIndex;
}

- (NSMutableArray *)backNowArray:(NSInteger)nowIndex {
    NSMutableArray *arrr = [NSMutableArray arrayWithArray:self.pointArray];
    if (nowIndex != 0) {
        arrr = @[].mutableCopy;
        for (NSInteger i = nowIndex; i<self.pointArray.count; i++) {
            [arrr addObject:self.pointArray[i]];
        }
        for (NSInteger i = 0; i<nowIndex; i++) {
            [arrr addObject:self.pointArray[i]];
        }
    }
    return arrr;
}


- (CAAnimationGroup *)backAnimaG:(NSInteger)tCounts pointArray:(NSArray *)array outPointArray:(NSArray *)outArray{
    
    NSMutableArray *anArray = [NSMutableArray array];
    CGFloat hidTime = 0.001;
    CGFloat movTime = 0.01;
    CGFloat waitTime = 0.1;
    if (tCounts == 1) {
        waitTime = 0.7;
    }
    CGFloat onceTime = (hidTime +movTime + waitTime);
    CGFloat onqTime = (onceTime)*array.count;
    for (int dx = 0; dx<tCounts; dx++) {
        for (int i = 0;i<array.count; i++) {
            CABasicAnimation *animation1 = [self backAnimaWith:0 :hidTime :(onceTime)*i+hidTime + onqTime*dx];
            [anArray addObject:animation1];

            CABasicAnimation *animation = [self backAnimaWith:1 :movTime :(onceTime)*i+hidTime*2 + onqTime*dx];
            animation.toValue=array[i];
            [anArray addObject:animation];

            CABasicAnimation *animation123 = [self backAnimaWith:2 :waitTime :(onceTime)*i+movTime+hidTime*2 + onqTime*dx];
            [anArray addObject:animation123];
        }
    }
    CGFloat countsTime = onqTime *tCounts;
    if (outArray.count > 0) {
        for (int i = 0;i<outArray.count; i++) {
            CGFloat begTime = (onceTime)*i + countsTime;
            CABasicAnimation *animation1 = [self backAnimaWith:0 :hidTime :begTime+hidTime];
            [anArray addObject:animation1];

            CABasicAnimation *animation = [self backAnimaWith:1 :movTime :begTime+hidTime*2];
            animation.toValue=outArray[i];
            [anArray addObject:animation];

            CABasicAnimation *animation123 = [self backAnimaWith:2 :waitTime :begTime+movTime+hidTime*2];
            [anArray addObject:animation123];
        }
        countsTime += onceTime*outArray.count;
    }
    
    
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = anArray;
    group.duration = countsTime;
    group.repeatCount = INFINITY;
    group.removedOnCompletion = NO;
    group.fillMode = kCAFillModeForwards;
    return group;
}

- (void)listDidAppear{
    [self getData];
}

- (CABasicAnimation *)backAnimaWith:(NSInteger)index :(CGFloat)durt :(CGFloat)begintime{
    CABasicAnimation *animation1 = [CABasicAnimation animation];
    if (index == 0) {
        animation1.keyPath = kHMD("opacity");

        animation1.fromValue = [NSNumber numberWithFloat:0];
        animation1.toValue = [NSNumber numberWithFloat:0.0];
    }else if (index == 1){
        animation1.keyPath = kHMD("transform.translation");

        animation1.fillMode = kCAFillModeForwards;
        animation1.removedOnCompletion = false;
    }else {
        animation1.keyPath = kHMD("opacity");

        animation1.fromValue = [NSNumber numberWithFloat:1];
        animation1.toValue = [NSNumber numberWithFloat:1];
    }
    animation1.duration = durt;
    animation1.beginTime = begintime;

    return animation1;
}


- (void)animationDidStop:(CAAnimation *)anim finished:(BOOL)flag{
    if (self.isShowGet) {
        [self showGetView];
    }
    [self.bggggView removeFromSuperview];
}

- (void)showTurnAnim:(NSInteger)showIndex {
    if (![self.view viewWithTag:888]) {
        [self loadWaitAnima];
    }

    UIImageView *img1 = [self.view viewWithTag:888].subviews[0];
    NSInteger nowIndex = [self backNowIndex];
    NSMutableArray *arrr = [self backNowArray:nowIndex];

    NSMutableArray *showOtarr = @[].mutableCopy;
    if (showIndex == nowIndex) {
        [showOtarr addObject:self.pointArray[showIndex]];
    }else{
        if (showIndex > nowIndex) {
            for (NSInteger i = nowIndex; i<=showIndex; i++) {
                [showOtarr addObject:self.pointArray[i]];
            }
        }else{
            for (NSInteger i = nowIndex; i<self.pointArray.count; i++) {
                [showOtarr addObject:self.pointArray[i]];
            }
            for (NSInteger i = 0; i<=showIndex; i++) {
                [showOtarr addObject:self.pointArray[i]];
            }
        }
    }
    [img1.layer removeAllAnimations];
    CAAnimationGroup *group = [self backAnimaG:3 pointArray:arrr outPointArray:showOtarr];
    group.delegate = self;
    group.repeatCount = 1;
    group.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    [img1.layer addAnimation:group forKey:kHMD("animation32")];

}

- (CGPoint)ceilPoint:(CGPoint )point1{
    return CGPointMake(round(point1.x), round(point1.y));
}

- (UIView *)listView{
    return self.view;
}


-(void)dealloc{
    kLog(@"转盘销毁1111111");
}
@end
