
#import "QYCLA_WQWMiningBaseView.h"
#import "WHC_AutoLayout.h"
#import <LEEAlert.h>
#import <POP.h>
#import "QYCLA_WQWMiningJackpotView.h"
#import "QYCLA_WQWMiningBuyHoeView.h"
#import "QYCLA_WQWMiningDigGetView.h"
#import "QYCLA_WQWNewGameModel.h"
#import "QYCLA_EggSettingView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_WQWMiningRuleView.h"
#import "QYCLA_WQWMiningMyRecordView.h"



@interface QYCLA_WQWMiningBaseView ()<UIGestureRecognizerDelegate>

@property (nonatomic, strong) UIView *containerView;

@property(nonatomic, assign) BOOL isDream;
@property(nonatomic, assign) BOOL inDig;

@property(nonatomic, strong) NSMutableArray <UIView *> *changeImgArray;
@property(nonatomic, strong) NSMutableArray <UIButton *> *digBtnArray;

@property(nonatomic, strong) UIImageView *leftProessImg;
@property(nonatomic, strong) UILabel *topHeadNoticeLab;
@property(nonatomic, strong) NSArray *rewardArray;
@property(nonatomic, assign) NSInteger showIndex;

@property(nonatomic, strong) UIImageView *middleContentImG;



@property(nonatomic, strong) WMiningInfoModel *infoModel;

@property(nonatomic, strong) NSMutableArray <UILabel *> *hoeCountArray;

@property (nonatomic, strong) SVGAPlayer *qyParm_bgplayer;
@property (nonatomic, strong) SVGAPlayer *qyParm_ttzplayer;
@property (nonatomic, strong) SVGAPlayer *qyParm_proesslayer;



@property(nonatomic, copy) NSDictionary *ruleData;
@end

@implementation QYCLA_WQWMiningBaseView

- (void)setRoom_id:(NSString *)room_id{
    _room_id = room_id;
    
    MJWeakSelf
    
    [QYCLA_CommonRequestManager qyFunc_miningInfoWithParameters:@{@"room_id":room_id} qySucHandler:^(id  _Nonnull responseObject) {

        WMiningInfoModel *model = [WMiningInfoModel yy_modelWithDictionary:responseObject[@"d"]];

        weakSelf.infoModel = model;
        [weakSelf refreshDataView];
        if (model.notify_group_id.isNotBlank) {
            [[QYCLA_YZEUIKit sharedInstance]qyParm_loginGroupByGroupID:model.notify_group_id WithSucc:^{
            } fail:^(int code, NSString *msg) {
            }];
        }
        
        if (![model.current_mining isEqualToString:kHMD("mining_dream")]) {

            weakSelf.isDream = false;
            [weakSelf changeImgType];
        }else{
            weakSelf.isDream = true;
            [weakSelf changeImgType];
        }
        [weakSelf refreshPoressView];
        [weakSelf qyFunc_showView];
    }];
    

    [QYCLA_CommonRequestManager qyFunc_miningRewardWithParameters:@{kHMD("pagesize"):@(50)} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = responseObject[@"d"];

        NSArray *dataArray = [NSArray yy_modelArrayWithClass:[WNewGameGiftModel class] json:[d[@"list"] yy_modelToJSONString]];

        if (dataArray.count > 0) {
            weakSelf.rewardArray = dataArray;
            weakSelf.showIndex = 0;
            [weakSelf changgeTopLab];
        }
    }];
}



- (void)changgeTopLab {
    if (self.showIndex  >= self.rewardArray.count) {
        self.showIndex = 0;
    }
    WNewGameGiftModel *model = self.rewardArray[self.showIndex];
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"恭喜" color:kWhiteColor font:kGlobelRegularFont(12)];
    
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[model.user_nickname qyFunc_returnMaxLengthStr:6] color:kColor(0xFFE954) font:kGlobelRegularFont(12)]];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"获得%@x%@",[model.gift_name qyFunc_returnMaxLengthStr:5],model.gift_number] color:kColor(0x96F5FF) font:kGlobelRegularFont(12)]];

    MJWeakSelf
    self.showIndex ++;
    [UIView transitionWithView:self.topHeadNoticeLab duration:0.3 options:UIViewAnimationOptionTransitionFlipFromTop animations:^{
        weakSelf.topHeadNoticeLab.attributedText = att1;
    } completion:^(BOOL finished) {
        [weakSelf performSelector:@selector(changgeTopLab) withObject:nil afterDelay:2.0];
    }];
}

- (void)digClick:(UIButton *)sender {
    if (self.inDig) {
        return;
    }
    NSInteger count = 1;
    if (sender.tag == 1) {
        count = 10;
    }else if (sender.tag == 2){
        count = 50;
    }
    NSInteger myCount = self.infoModel.mining_lucky.shovel_num;
    if (self.isDream) {
        myCount = self.infoModel.mining_dream.shovel_num;
    }
    MJWeakSelf
    if (count > myCount) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:self.isDream?@"梦幻星道具不足~":@"许愿星道具不足~" content:@"是否前去购买" leftTitle:@"取消" rightRititle:@"购买" rightAction:^{
            [weakSelf showBuyHowView:!weakSelf.isDream];
        }];
        return;
    }

    [QYCLA_CommonRequestManager qyFunc_miningDigWithParameters:@{@"room_id":self.room_id,kHMD("number"):@(count)} isLucky:!self.isDream qySucHandler:^(id  _Nonnull responseObject) {

        WMiningDigModel *model = [WMiningDigModel yy_modelWithDictionary:responseObject[@"d"]];

        
        if (weakSelf.isDream) {
            weakSelf.infoModel.mining_dream.shovel_num = model.shovel_number;
        }else{
            weakSelf.infoModel.mining_lucky.shovel_num = model.shovel_number;
        }
        [weakSelf refreshDataView];

        weakSelf.inDig = true;
        [KKPSVG play:weakSelf.isDream?kHMD("mining_dream_dig"):kHMD("mining_lucky_dig") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

            weakSelf.qyParm_ttzplayer.videoItem = videoItem;
            [weakSelf.qyParm_ttzplayer startAnimation];
            
            AsyncRunAfter(^{
                weakSelf.middleContentImG.hidden = true;
            }, 0.2);

            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((weakSelf.isDream?0.7:0.8) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.middleContentImG.hidden = false;
                [weakSelf.qyParm_ttzplayer stopAnimation];
                
                QYCLA_WQWMiningDigGetView *view = [[QYCLA_WQWMiningDigGetView alloc]initGet:weakSelf.isDream withDataArray:model.gift];
                view.frame = CGRectMake(0, 0, kWidth, kHeight);
                [QYCLA_YZEGlobalTool showCustomView:view];
                if (model.gift.count == 1) {
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [view qyFunc_hideView];
                    });
                }

                [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:model.progress_push_data] groupId:weakSelf.infoModel.notify_group_id];
                if ([model.gift_push_data objectForKey:@"type"]) {

                    [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:model.gift_push_data] groupId:weakSelf.infoModel.notify_group_id];
                }
                weakSelf.inDig = false;
            });
        } failureBlock:^(NSError * _Nullable error) {
            weakSelf.inDig = false;
        }];
    }];
}

- (void)qyFunc_mining_change :(NSNotification *)noti {
    NSDictionary *dicdata = noti.object;
    self.infoModel.current_mining = dicdata[kHMD("mining_flg")];

    if ([dicdata[kHMD("mining_flg")] isEqualToString:kHMD("mining_dream")]) {

        self.infoModel.mining_dream.progress = [dicdata integerValueForKey:kHMD("mining_progress") default:0];

        self.infoModel.mining_dream.mining_value_config = [dicdata integerValueForKey:kHMD("mining_value_config") default:0];

    }else{
        self.infoModel.mining_lucky.progress = [dicdata integerValueForKey:kHMD("mining_progress") default:0];

        self.infoModel.mining_lucky.mining_value_config = [dicdata integerValueForKey:kHMD("mining_value_config") default:0];

    }
    [self refreshPoressView];
}

- (void)refreshPoressView {
    CGFloat radit = 1.0;
    
    BOOL needchanggeAni = false;
    
    if ([self.infoModel.current_mining isEqualToString:kHMD("mining_dream")]) {

        if (!self.isDream) {
            self.isDream = true;
            needchanggeAni = true;
        }
        radit = @(self.infoModel.mining_dream.progress).floatValue/@(self.infoModel.mining_dream.mining_value_config).floatValue;
    
    }else{
        if (self.isDream) {
            self.isDream = false;
            needchanggeAni = true;
        }
        radit = @(self.infoModel.mining_lucky.progress).floatValue/@(self.infoModel.mining_lucky.mining_value_config).floatValue;
    }
    
    if (needchanggeAni) {
        MJWeakSelf
//    NSLog(@"%@",kstrForMat(qyParm_MCOSVGABS, kHMD("mining_open.svga")));
//    NSLog(@"%@",qyParm_MCOSVGA15);
    [KKPSVG playByName2:self.isDream?@"mining_open":@"mining_close" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            UIView *view = [UIView new];
            view.backgroundColor = kRGBColor(0x000000, 0.8);
            view.tag = 999988888;
            [self addSubview:view];
            [view whc_AutoSize:0 top:0 right:0 bottom:0];

            SVGAPlayer *bgplay2 = [[SVGAPlayer alloc]init];
            bgplay2.contentMode = UIViewContentModeScaleAspectFill;
            bgplay2.loops = 1;
            bgplay2.userInteractionEnabled = false;
            [view addSubview:bgplay2];
        
            bgplay2.whc_SizeEqualView(weakSelf.containerView).whc_CenterToView(CGPointZero, weakSelf.containerView);
            bgplay2.videoItem = videoItem;
            [bgplay2 startAnimation];

            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((weakSelf.isDream?4.6:2.6) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf changeImgType];
                [UIView animateWithDuration:0.3 animations:^{
                    view.alpha = 0;
                } completion:^(BOOL finished) {
                    [view removeFromSuperview];
                }];
            });
        }];
    }
    
    //如果分值比例大于1 就等于1
    if (radit > 1){
        radit = 1;
    }
    if (isinf(radit)) {
        radit = 0;
    }
    CGFloat heigh = kScaleWidth(15) + kScaleWidth(141 * radit);
    self.leftProessImg.whc_Height(heigh);
    [UIView animateWithDuration:0.3 animations:^{
        [self.leftProessImg.superview layoutIfNeeded];
    }];
}
     

- (void)refreshDataView {
    
    self.hoeCountArray[0].text = kstrForMat(self.infoModel.mining_lucky.shovel_num>9999?@"":@"许愿星：", @(self.infoModel.mining_lucky.shovel_num).stringValue);
    self.hoeCountArray[1].text = kstrForMat(self.infoModel.mining_dream.shovel_num>9999?@"":@"梦幻星：", @(self.infoModel.mining_dream.shovel_num).stringValue);
    
}


- (void)dealloc{
    [[QYCLA_YZEUIKit sharedInstance]qyParm_logouGroupByGroupID:self.infoModel.notify_group_id WithSucc:^{
    } fail:^(int code, NSString *msg) {
    }];
    [NSNotification cancelPreviousPerformRequestsWithTarget:self];
    kRemove_Observer(self);
    kLog(@"掘金销毁");
}



- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}
- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_mining_change:) name:kHMD("qyParm_all_mining_change") object:nil];


}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if (touch.view.tag == 999988888) {
        return NO;
    }
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}

- (void)qyFunc_didEnterBackgroud {
}

- (void)qyFunc_didBecomeActive {
}



- (void)showJackpotView {
    QYCLA_WQWMiningJackpotView *instructionView = [[QYCLA_WQWMiningJackpotView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    instructionView.isDream = self.isDream;
    instructionView.ruleData = self.ruleData;
    [QYCLA_YZEGlobalTool showCustomView:instructionView];
}

- (void)showBuyHowView :(BOOL)isLeft {
    QYCLA_WQWMiningBuyHoeView *view = [[QYCLA_WQWMiningBuyHoeView alloc]initWithPram:self.isDream :isLeft];
    view.frame = CGRectMake(0, 0, kWidth, kHeight);
    view.room_id = self.room_id;
    view.infoModel = self.infoModel;
    MJWeakSelf
    [view setQyParm_exchangeSuccessHandler:^(NSString * _Nonnull hoe_count) {
        if (isLeft) {
            weakSelf.infoModel.mining_lucky.shovel_num = hoe_count.integerValue;
        }else{
            weakSelf.infoModel.mining_dream.shovel_num = hoe_count.integerValue;
        }
        [weakSelf refreshDataView];
    }];
    [QYCLA_YZEGlobalTool showCustomView:view];
}

- (void)showRuleView {
    QYCLA_WQWMiningRuleView *instructionView = [[QYCLA_WQWMiningRuleView alloc] initWithDream:self.isDream];
    instructionView.frame = CGRectMake(0, 0, kWidth, kHeight);
    instructionView.ruleData = self.ruleData;
    [QYCLA_YZEGlobalTool showCustomView:instructionView];
}

- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kWidth;
    CGFloat containerViewH = kScaleWidth(505);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    
    self.changeImgArray = [NSMutableArray array];
    self.digBtnArray = [NSMutableArray array];
    self.hoeCountArray = [NSMutableArray array];
    
    UIImageView *bgImG = [UIImageView new];
    [containerView addSubview:bgImG];
    [self.changeImgArray addObject:bgImG];
    
    UIImageView *bgtitleImG = [UIImageView new];
    [containerView addSubview:bgtitleImG];
    [self.changeImgArray addObject:bgtitleImG];
    
    UIImageView *middleContentImG = [UIImageView new];
    middleContentImG.contentMode = UIViewContentModeScaleAspectFill;
    [containerView addSubview:middleContentImG];
    [self.changeImgArray addObject:middleContentImG];
    self.middleContentImG = middleContentImG;
    
    SVGAPlayer *bgplay1 = [[SVGAPlayer alloc]init];
    bgplay1.contentMode = UIViewContentModeScaleAspectFill;
    bgplay1.userInteractionEnabled = false;
    [containerView addSubview:bgplay1];
    [bgplay1 whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_bgplayer = bgplay1;

    SVGAPlayer *bgplay2 = [[SVGAPlayer alloc]init];
    bgplay2.contentMode = UIViewContentModeScaleAspectFill;
    bgplay2.userInteractionEnabled = false;
    [containerView addSubview:bgplay2];
    self.qyParm_ttzplayer = bgplay2;
    bgplay2.whc_TopSpace(kScaleWidth(140)).whc_CenterX(0).whc_SizeWH(kScaleWidth(245));


    SVGAPlayer *bgplay3 = [[SVGAPlayer alloc]init];
    bgplay3.userInteractionEnabled = false;
    self.qyParm_proesslayer = bgplay3;

    
    
    
    UIButton *ruleBnt = [UIButton new];
    ruleBnt.tag = 10000;
    [containerView addSubview:ruleBnt];
    [self.changeImgArray addObject:ruleBnt];
    MJWeakSelf
    [ruleBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        if (weakSelf.ruleData) {
            [weakSelf showRuleView];
        }else{
            [QYCLA_CommonRequestManager qyFunc_miningJackpotListWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
                weakSelf.ruleData = responseObject[@"d"];

                [weakSelf showRuleView];
            }];
        }

    }];
    

    UIButton *setinBnt = [UIButton new];
    [containerView addSubview:setinBnt];
    [self.changeImgArray addObject:setinBnt];
    
    [setinBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_EggSettingView *instructionView = [[QYCLA_EggSettingView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        instructionView.settingType = 1;
        [instructionView qyFunc_setNoticeStatus:weakSelf.infoModel.notice_gift_flg];
        instructionView.qyParm_noticeSuccessHandler = ^(NSString * _Nonnull notice_gift_flg) {
            weakSelf.infoModel.notice_gift_flg = notice_gift_flg;
        };
        [QYCLA_YZEGlobalTool showCustomView:instructionView];
    }];
    
    UIButton *jackBtn = [[UIButton alloc]init];
    [jackBtn setBackgroundImage:kIMAGEMake(kHMD("mining_jackpot")) forState:UIControlStateNormal];

    [containerView addSubview:jackBtn];
    UIImageView *jac2img = [UIImageView qyFunc_markImageByName:kHMD("mining_jackpot2")];

    [jackBtn addSubview:jac2img];
    jac2img.whc_SizeWH(kScaleWidth(36)).whc_CenterX(0).whc_TopSpace(kScaleWidth(7.5));
    [jackBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        
        if (weakSelf.ruleData) {
            [weakSelf showJackpotView];
        }else{
            [QYCLA_CommonRequestManager qyFunc_miningJackpotListWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
                weakSelf.ruleData = responseObject[@"d"];

                [weakSelf showJackpotView];
            }];
        }
    }];
    
    UIButton *recodBtn = [[UIButton alloc]init];
    [recodBtn setBackgroundImage:kIMAGEMake(kHMD("miing_myrecord")) forState:UIControlStateNormal];

    [containerView addSubview:recodBtn];
    UIImageView *jac2img32 = [UIImageView qyFunc_markImageByName:kHMD("miing_myrecord2")];

    [recodBtn addSubview:jac2img32];
    jac2img32.whc_SizeWH(kScaleWidth(36)).whc_CenterX(0).whc_TopSpace(kScaleWidth(7.5));

    [recodBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_WQWMiningMyRecordView *instructionView = [[QYCLA_WQWMiningMyRecordView alloc] initWithDream:weakSelf.isDream];
        instructionView.frame = CGRectMake(0, 0, kWidth, kHeight);
        [QYCLA_YZEGlobalTool showCustomView:instructionView];
    }];

    
    
    UIImageView *topheaBg = [UIImageView qyFunc_markImageByName:kHMD("mining_top_b")];

    [containerView addSubview:topheaBg];
    
        UILabel *topheaLab = [UILabel new];
        topheaLab.textAlignment = NSTextAlignmentCenter;
        [topheaBg addSubview:topheaLab];
        topheaLab.whc_CenterY(0).whc_LeftSpace(kScaleWidth(25)).whc_RightSpace(kScaleWidth(25));
        self.topHeadNoticeLab = topheaLab;


        
    UIImageView *tleftopheaBg = [UIImageView qyFunc_markImageByName:kHMD("mining_left_pros")];

    
    UIImageView *lefPrco = [UIImageView new];
    [containerView addSubview:lefPrco];
    [containerView addSubview:bgplay3];
    [containerView addSubview:tleftopheaBg];
    bgplay3.whc_Size(kScaleWidth(20), kScaleWidth(40)).whc_CenterXToView(0, lefPrco).whc_TopSpaceEqualViewOffset(lefPrco, -kScaleWidth(18));

    
    self.leftProessImg = lefPrco;
    lefPrco.layer.cornerRadius = kScaleWidth(6);
    lefPrco.clipsToBounds = true;
    
    UIImage *botmImg = [UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = [kWhiteColor colorWithAlphaComponent:0.2];
        corner.radius = QQRadiusMakeSame(kScaleWidth(18));
    } size:CGSizeMake(kScaleWidth(145), kScaleWidth(36))];
    for (int i =0; i<2 ; i++) {
        UIView *botmView = [UIView new];
        botmView.userInteractionEnabled = true;
        [botmView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf showBuyHowView:i==0];
        }]];
        UIImageView *btmimgv = [[UIImageView alloc]initWithImage:botmImg];
        [botmView addSubview:btmimgv];
        btmimgv.whc_Center(0, 0);
        
        UIImageView *lefHoe = [UIImageView  qyFunc_markImageByName:kstrForMat(kHMD("mining_hoe"), i==0?@"1":@"2")];

        UILabel *lahoe = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
        UIImageView *righthu = [UIImageView new];
        [self.changeImgArray addObject:righthu];

        UILabel *lefthoeLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
        lefthoeLab.text = i==0?@"许愿星：0":@"梦幻星：0";
        [self.hoeCountArray addObject:lefthoeLab];
        
        [botmView addSubview:lefHoe];
        [botmView addSubview:lahoe];
        [botmView addSubview:righthu];
        [botmView addSubview:lefthoeLab];

        lefHoe.whc_SizeWH(kScaleWidth(21)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(13));
        righthu.whc_RightSpace(kScaleWidth(5)).whc_SizeWH(kScaleWidth(30)).whc_CenterY(0);
        lahoe.whc_CenterY(0).whc_LeftSpaceToView(5, lefHoe).whc_RightSpaceToView(5, righthu);
        lefthoeLab.whc_CenterY(0).whc_LeftSpaceToView(5, lefHoe).whc_RightSpaceToView(3, righthu);
        [containerView addSubview:botmView];
        CGFloat wid = kScaleWidth(145);
        botmView.whc_Size(wid, kScaleWidth(36)).whc_BottomSpace(kScaleWidth(27)).whc_CenterX(i==0?-wid/2 - kScaleWidth(6):wid/2+kScaleWidth(6));
    }
    
    for (int i= 0; i<3; i++) {
        UIButton *but1 = [UIButton new];
        but1.tag = i;
        [but1 addTarget:self action:@selector(digClick:) forControlEvents:UIControlEventTouchUpInside];
        [self.digBtnArray addObject:but1];
        [self.changeImgArray addObject:but1];
    }
    

    
    
    [bgImG whc_AutoSize:0 top:0 right:0 bottom:0];
    bgtitleImG.whc_TopSpaceEqualView(bgImG).whc_LeftSpaceEqualView(bgImG).whc_RightSpaceEqualView(bgImG).whc_SizeWH(kScaleWidth(95));
    middleContentImG.whc_TopSpace(kScaleWidth(140)).whc_CenterX(0).whc_SizeWH(kScaleWidth(245));
    ruleBnt.whc_TopSpace(kScaleWidth(33)).whc_RightSpace(kScaleWidth(77)).whc_SizeWH(kScaleWidth(25));
    setinBnt.whc_TopSpace(kScaleWidth(68)).whc_RightSpace(kScaleWidth(10)).whc_SizeWH(kScaleWidth(26));

    jackBtn.whc_Size(kScaleWidth(50), kScaleWidth(55)).whc_RightSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(151));
    recodBtn.whc_SizeEqualView(jackBtn).whc_RightSpaceEqualView(jackBtn).whc_TopSpaceToView(10, jackBtn);
    
    
    topheaBg.whc_TopSpace(kScaleWidth(103)).whc_CenterX(0).whc_Size(kScaleWidth(253), kScaleWidth(33));
    tleftopheaBg.whc_LeftSpace(kScaleWidth(32)).whc_TopSpace(kScaleWidth(156)).whc_Size(kScaleWidth(20), kScaleWidth(166));

    lefPrco.whc_BottomSpaceEqualViewOffset(tleftopheaBg, kScaleWidth(4)).whc_CenterXToView(0, tleftopheaBg);


    __block CGFloat left = kScaleWidth(30);
    [self.digBtnArray enumerateObjectsUsingBlock:^(UIButton * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [containerView addSubview:obj];
        obj.whc_LeftSpace(left).whc_Size(kScaleWidth(100), kScaleWidth(51)).whc_TopSpace(kScaleWidth(374));
        left += kScaleWidth(108);
    }];
    

    
    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = kHMD("transform.translation.y");
    animation.values = @[@(0),@(-1),@(0),@(1),@(0)];
    animation.duration = 2;
    animation.repeatCount = MAXFLOAT;
    animation.removedOnCompletion = false;
    [jac2img32.layer addAnimation:animation forKey:nil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [jac2img.layer addAnimation:animation forKey:nil];
    });

}


- (void)changeProessImg{
    CATransition *transition = [CATransition animation];
    transition.duration = 0.3;
    transition.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    transition.type = kCATransitionFade;
    [self.leftProessImg.layer addAnimation:transition forKey:@"a"];

    [self.leftProessImg setImage:[[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = self.isDream?kColor(0x66FFFD):kColor(0xFFF282);
        graColor.toColor = self.isDream?kColor(0xD42AFF):kColor(0xFF743E);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(12), kScaleWidth(150)) cornerRadius:QQRadiusZero]qyFunc_defaultCapInsetsResizableImage]];
}

- (void)changeImgType{
    [self changeProessImg];
    MJWeakSelf
//    [KKPSVG play:self.isDream?kHMD("mining_dream_bg"):kHMD("mining_lucky_bg") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//
//        weakSelf.qyParm_bgplayer.videoItem = videoItem;
//        [weakSelf.qyParm_bgplayer startAnimation];
//    } failureBlock:^(NSError * _Nullable error) {
//    }];
//    [KKPSVG play:self.isDream?kHMD("mining_prs_down"):kHMD("mining_prs_up") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//
//        weakSelf.qyParm_proesslayer.videoItem = videoItem;
//        [weakSelf.qyParm_proesslayer startAnimation];
//    } failureBlock:^(NSError * _Nullable error) {
//    }];
//    [KKPSVG play:self.isDream?kHMD("mining_dream_wait"):kHMD("mining_lucky_wait") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//
//        weakSelf.qyParm_ttzplayer.videoItem = videoItem;
//        [weakSelf.qyParm_ttzplayer startAnimation];
//        weakSelf.qyParm_waitItem = videoItem;
//    } failureBlock:^(NSError * _Nullable error) {
//    }];
    

    CATransition *transition = [CATransition animation];
    transition.duration = 0.3;
    transition.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    transition.type = kCATransitionFade;
    
    NSMutableArray *imgArr = @[kHMD("mining_bg_"),kHMD("mining_bg_title_"),kHMD("mining_bg_middle_icon_"),kHMD("mining_rule_"),kHMD("mining_sett_"),kHMD("mining_hoeadd1_"),kHMD("mining_hoeadd2_"),kHMD("mining_dig1_"),kHMD("mining_dig2_"),kHMD("mining_dig3_")].mutableCopy;

    [self.changeImgArray enumerateObjectsUsingBlock:^(UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (imgArr.count <= idx) {
            *stop = true;
        }
        [obj.layer addAnimation:transition forKey:@"a"];
        UIImage *img = kIMAGEMake(kstrForMat(imgArr[idx], self.isDream?@"2":@"1"));

        if ([obj isKindOfClass:[UIImageView class]]) {
            [(UIImageView *)obj setImage:img];
        }else if ([obj isKindOfClass:[UIButton class]]){
            if(obj.tag == 10000){
                UIButton *ruleBnt = (UIButton *)obj;
                ruleBnt.whc_RightSpace(kScaleWidth(self.isDream?41:77));
            }
            
            [(UIButton *)obj setImage:img forState:UIControlStateNormal];
        }
    }];


}




- (void)qyFunc_hideView {
    if (self.inDig) {
        return;
    }
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.top = weakSelf.height;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    MJWeakSelf
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.bottom = weakSelf.height;
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
}

@end

