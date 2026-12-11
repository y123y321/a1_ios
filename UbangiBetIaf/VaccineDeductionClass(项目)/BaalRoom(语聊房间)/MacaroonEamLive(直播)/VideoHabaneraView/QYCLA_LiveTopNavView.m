
#import "QYCLA_LiveTopNavView.h"

#import "QYCLA_MarqueeView.h"
#import "QYCLA_SeatRippleView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GifFaceTool.h"
#import "QYCLA_SVGPas.h"


@interface QYCLA_LiveTopNavView()
@property (nonatomic, weak) UIButton *qyParm_closeButton;

@property (nonatomic, weak) UIButton *qyParm_backButton;
@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, strong) UIButton *qyParm_collectionButton;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) QYCLA_MarqueeView *qyParm_marqueeView;




@property (nonatomic, strong) UILabel *qyParm_idLabel;
@property (nonatomic, strong) UILabel *qyParm_inLiveLabel;


@property (nonatomic, weak) QYCLA_BUserBoxImageView *animatedImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@property (nonatomic, weak) QYCLA_SeatRippleView *qyParm_rippleView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_magicImageView;



@property (nonatomic, weak) UIView *qyParm_topHeadView;


@property (assign, nonatomic) NSInteger qyParm_countNum;
@property (strong, nonatomic) YYTimer *qyParm_liveTimer;



@property (assign, nonatomic) NSInteger qyParm_emtionCount;
@property (strong, nonatomic) YYTimer *qyParm_emtionTimer;


//@property (nonatomic, weak) UIImageView *qyParm_cpBgImg;
//@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_cpUserImg;


@property (nonatomic, weak) SVGAPlayer *qyParm_headLongSvg;
@property (nonatomic, weak) SVGAPlayer *qyParm_headLeftSvg;
@end


@implementation QYCLA_LiveTopNavView


- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addRouter];
        
        
    }
    return self;
}


- (void)qyFunc_addRouter {
    
    
    
    
    
    MJWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("live_room_mesg_click_follow") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf xz_collectionAction];
    }];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showRipple:) name:qyParm_MCOSeatRippleNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_seatEmoticon:) name:qyParm_MCORoomSeatEmoticonNotification object:nil];
    

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(PlayMagic:) name:kHMD("PlayMagic") object:nil];

    [self.qyParm_magicImageView addObserverBlockForKeyPath:kHMD("currentAnimatedImageIndex") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {


        if ([newVal integerValue] == weakSelf.qyParm_magicImageView.animationImages.count) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.qyParm_magicImageView.image = [UIImage new];
                weakSelf.qyParm_magicImageView.hidden = true;
            });
        }
    }];
    [self.qyParm_collectionButton addObserverBlockForKeyPath:kHMD("hidden") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        weakSelf.qyParm_marqueeView.width = (newVal == @(YES)) ?kScaleWidth(110):kScaleWidth(110 - 49);

//        weakSelf.qyParm_marqueeView.width = (newVal == @(YES)) ?kScaleWidth(110):kScaleWidth(96);
    }];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_seatUserChangeInfo:) name:qyParm_MCOSeatUserChangeInfoNotification object:nil];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomStartLive:) name:qyParm_MCOLiveRoomStartLive object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomEndLive:) name:qyParm_MCOLiveRoomEndLive object:nil];
}


- (void)qyFunc_liveRoomStartLive:(NSNotification *)noti {

    [self changgeLiveing:true];
}
- (void)qyFunc_liveRoomEndLive:(NSNotification *)noti {
    [self changgeLiveing:false];

}

- (void)qyFunc_seatUserChangeInfo:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

        if (seat_number  == 0) {
            QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
            if ([qyParm_userModel.user_id isEqualToString:self.qyParm_baseModel.room_owner_info.user_id]) {
                [self.qyParm_hostImageView qyFunc_setImageWithUrl:qyParm_userModel.user_avatar];
            }
        }
    }
}

- (void)qyFunc_updateUI {

    self.qyParm_marqueeView.qyParm_marqueeTextArray = @[self.qyParm_baseModel.room_owner_info.user_nickname];
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {

    MJWeakSelf
    if (!self.qyParm_baseModel) {
        NSString *str = [qyParm_baseModel.room_owner_info.user_gender isEqualToString:kMale]?kHMD("tt_live_hm"):kHMD("tt_live_hfm");

        [KKPSVG play:str completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.qyParm_headLeftSvg.videoItem = videoItem;
            [weakSelf.qyParm_headLeftSvg startAnimation];
        }];
//        [KKPSVG playByName2:[str stringByAppendingString:kHMD("long")] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//
//            weakSelf.qyParm_headLongSvg.videoItem = videoItem;
//            [weakSelf.qyParm_headLongSvg startAnimation];
//        }];
    }
    
    self.qyParm_baseModel = qyParm_baseModel;
    [self qyFunc_updateUI];
    if (qyParm_baseModel.is_MyLive) {
        self.qyParm_collectionButton.hidden = true;
    }else{
        self.qyParm_collectionButton.hidden = [self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"];




    }
    
    self.qyParm_idLabel.text = [NSString stringWithFormat:@"%@", qyParm_baseModel.room_number];
    
    
    
    [self qyFunc_updateHeadModel:qyParm_baseModel.room_owner_info];
    
    if ([qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {




        [self changgeLiveing:true];
    }else{
        [self changgeLiveing:false];
    }
    if (qyParm_baseModel.is_MyLive && [qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {



            _qyParm_countNum = [qyParm_baseModel.live_duration integerValue];
            [self qyParm_liveTimer];
    }
}



- (void)changgeLiveing:(BOOL)qyParm_inLive {
    
    self.qyParm_inLiveLabel.hidden = false;

    if (qyParm_inLive) {
        self.qyParm_moreButton.hidden = false;
        self.qyParm_closeButton.whc_Width(0);
        if (self.qyParm_baseModel.is_MyLive) {
            self.qyParm_backButton.hidden = true;
        }else{
            self.qyParm_inLiveLabel.text = @"直播中";
            self.qyParm_backButton.hidden = false;
        }
    }else{
        self.qyParm_backButton.hidden = true;
        self.qyParm_closeButton.whc_Width(kScaleWidth(24));
        self.qyParm_moreButton.hidden = true;
        [self.qyParm_liveTimer invalidate];
        self.qyParm_liveTimer = nil;
        self.qyParm_inLiveLabel.text = @"未开播";
    }
}


- (void)qyFunc_tapHost {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = self.qyParm_baseModel.room_owner_info.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}


- (void)qyFunc_updateHeadModel:(QYCLA_VoiceRoomOnlineModel *)qyParm_seatModel {

    [self.qyParm_hostImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_avatar];
    self.qyParm_rippleView.hidden = NO;
    
}

- (void)xz_collectionAction {
    
    self.qyParm_collectionButton.userInteractionEnabled = false;
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.qyParm_collectionButton.userInteractionEnabled = true;
    });
    
    kWeakObj(self);
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:@{kHMD("to_user_id"):self.qyParm_baseModel.room_owner_info.user_id,kHMD("remove_flg"):@"N"} qySucHandler:^(id  _Nonnull responseObject) {




        kStrongObj(self);
        [self qyFunc_followRoom];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomFollowRoomSuccessNotification object:nil];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]) {




    }
}

- (void)qyFunc_cancleFollow {
    
    self.qyParm_baseModel.user_follow_flg = @"N";




    
    self.qyParm_collectionButton.hidden = NO;
    
}

- (void)qyFunc_followRoom {
    
    self.qyParm_baseModel.user_follow_flg = @"Y";




    self.qyParm_collectionButton.hidden = YES;
}


- (void)qyFunc_touchBack {
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomShrinkRouter];
    
}


- (void)qyFunc_showRipple:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *user_id = [data valueForKey:@"user_id"];



    if ([user_id isEqualToString:self.qyParm_baseModel.room_owner_info.user_id]) {
        self.qyParm_rippleView.qyParm_effectsUrl = [data valueForKey:kHMD("user_sound_wave_source")];

        [self.qyParm_rippleView qyFunc_showRipple];
    }
}

- (void)qyFunc_seatEmoticon:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
        if (seat_number.isNotBlank) {
            if ([seat_number isEqualToString:@"0"] ) {





                NSString *emoticon_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"emoticon_id"]];
                NSString *seat_emoticon_gif = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_emoticon_gif"]];
                NSString *seat_emoticon_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_emoticon_name"]];
                
                self.animatedImageView.image = [[QYCLA_GifFaceTool shareInstance] qyFunc_getGifFaceImageWithEmoticon_id:emoticon_id emoticon_name:seat_emoticon_name emoticon_gift:seat_emoticon_gif];
                self.animatedImageView.hidden = NO;
                [self.qyParm_emtionTimer invalidate];
                self.qyParm_emtionTimer = nil;
                [self qyParm_emtionTimer];
            }
        }
    }
}


- (void)PlayMagic:(NSNotification *)noti {
    NSDictionary *data = [noti.object objectForKey:@"data"];


    
    NSArray *qyParm_user_list = [data objectForKey:@"user_list"];


    NSString *gift_magical_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_magical_source"]];
    
    NSArray *user_listModels = [NSArray yy_modelArrayWithClass:[YZEVoiceRoomBaseRoomSeatModel class] json:qyParm_user_list.yy_modelToJSONString];
    
    if (user_listModels.count > 0) {
        [user_listModels enumerateObjectsUsingBlock:^(YZEVoiceRoomBaseRoomSeatModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (obj.room_seat_number.intValue == 0) {
                    self.qyParm_magicImageView.hidden = false;
                    [self.qyParm_magicImageView qyFunc_setImageWithUrl:gift_magical_source];
            }
                *stop = true;
                return;
        }];
    }
}


- (void)qyFunc_setUpView {
    SVGAPlayer *plae1 = [SVGAPlayer new];
    plae1.hidden = YES;
    self.qyParm_headLongSvg = plae1;
    [self addSubview:plae1];
    SVGAPlayer *plae12 = [SVGAPlayer new];
    plae12.hidden = YES;
    self.qyParm_headLeftSvg = plae12;
    [self addSubview:plae12];

    plae1.whc_Size(kScaleWidth(350), kScaleWidth(140)).whc_RightSpace(0).whc_TopSpace(0);
    plae12.whc_SizeWH(kScaleWidth(108)).whc_LeftSpace(kScaleWidth(12)).whc_TopSpace(kScaleWidth(16));
    
    
    

    UIView *containerView = [UIView new];
    [self addSubview:containerView];
    containerView.whc_TopSpace(0).whc_BottomSpace(0).whc_LeftSpace(0).whc_Width(kScaleWidth(260));
    self.containerView = containerView;
    
    

    
    

    QYCLA_SeatRippleView *qyParm_rippleView = [[QYCLA_SeatRippleView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(94), kScaleWidth(94))];
    qyParm_rippleView.hidden = YES;
    [containerView addSubview:qyParm_rippleView];
    self.qyParm_rippleView = qyParm_rippleView;

    QYCLA_BUserImageView *qyParm_hostImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_hostImageView.userInteractionEnabled = YES;
    qyParm_hostImageView.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_hostImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapHost)]];
    [containerView addSubview:qyParm_hostImageView];
    self.qyParm_hostImageView = qyParm_hostImageView;




    QYCLA_BUserBoxImageView *animatedImageView = [[QYCLA_BUserBoxImageView alloc] init];
    [containerView addSubview:animatedImageView];
    self.animatedImageView = animatedImageView;


    QYCLA_MarqueeView *qyParm_marqueeView = [[QYCLA_MarqueeView alloc] init];
    qyParm_marqueeView.qyParm_textFont = kGlobelRegularFont(12);
    qyParm_marqueeView.textAlignment = NSTextAlignmentLeft;

    [containerView addSubview:qyParm_marqueeView];
    self.qyParm_marqueeView = qyParm_marqueeView;

    QYCLA_BUserBoxImageView *qyParm_magicImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_magicImageView.hidden = YES;
    [containerView addSubview:qyParm_magicImageView];
    self.qyParm_magicImageView = qyParm_magicImageView;

    UIColor *defaultColor = kRGBColor(0xFFffff, 0.7);

    UILabel *qyParm_idLabel = [[UILabel alloc] init];
    qyParm_idLabel.textColor = defaultColor;
    qyParm_idLabel.font = kGlobelRegularFont(11);
    [containerView addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;


    UILabel *qyParm_inLiveLabel = [[UILabel alloc] init];
    qyParm_inLiveLabel.textColor = defaultColor;
    qyParm_inLiveLabel.font = kGlobelRegularFont(9);
    [containerView addSubview:qyParm_inLiveLabel];
    self.qyParm_inLiveLabel = qyParm_inLiveLabel;


    CGFloat imNetStatusImageViewW = kScaleWidth(6);

    UIImageView *qyParm_imNetStatusImageView = [[UIImageView alloc] init];
    [containerView addSubview:qyParm_imNetStatusImageView];
    kCornerViewBorderRadius(qyParm_imNetStatusImageView, imNetStatusImageViewW*0.5, 0, [UIColor clearColor]);
    self.qyParm_imNetStatusImageView = qyParm_imNetStatusImageView;

    UIImageView *idiImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_navigationbar_id"))];

    [containerView addSubview:idiImg];


    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    CGFloat hostImageViewW = kScaleWidth(40);
    CGFloat hostImageViewH = kScaleWidth(40);
    qyParm_hostImageView.whc_Size(hostImageViewW, hostImageViewH).whc_LeftSpace(kScaleWidth(36)).whc_TopSpace(kScaleWidth(27));
    kCornerViewBorderRadius(qyParm_hostImageView, hostImageViewH*0.5, 0, [UIColor clearColor]);
    qyParm_rippleView.whc_Size(kScaleWidth(94), kScaleWidth(94)).whc_CenterToView(CGPointZero, qyParm_hostImageView);
    animatedImageView.whc_Size(hostImageViewW *1.1, hostImageViewH*1.1).whc_CenterToView(CGPointZero, qyParm_hostImageView);
    qyParm_magicImageView.whc_SizeEqualView(animatedImageView).whc_CenterToView(CGPointZero, qyParm_hostImageView);

    qyParm_marqueeView.frame = CGRectMake(hostImageViewW + kScaleWidth(36+10.5), kScaleWidth(27), kScaleWidth(110-49), kScaleWidth(15));

    qyParm_imNetStatusImageView.whc_Size(imNetStatusImageViewW, imNetStatusImageViewW).whc_RightSpaceToView(5, qyParm_marqueeView).whc_CenterYToView(0, qyParm_marqueeView);

    idiImg.whc_Size(kScaleWidth(10), kScaleWidth(10)).whc_TopSpaceEqualViewOffset(qyParm_hostImageView, kScaleWidth(18)).whc_LeftSpaceEqualView(qyParm_marqueeView);
    qyParm_idLabel.whc_CenterYToView(0, idiImg).whc_LeftSpaceToView(2, idiImg);
    qyParm_inLiveLabel.whc_BottomSpaceEqualView(qyParm_hostImageView).whc_LeftSpaceEqualView(idiImg);


    UIButton *collectionBtn = [UIButton new];
    [collectionBtn setImage:[UIImage imageNamed:@"live_guanzhu_btn"] forState:UIControlStateNormal];
//    [collectionBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(34), kScaleWidth(24))] forState:UIControlStateNormal];
//    [collectionBtn setTitle:@"关注" forState:UIControlStateNormal];
//    [collectionBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
//    [collectionBtn.titleLabel setFont:kGlobelMediumFont(10)];

    [collectionBtn addTarget:self action:@selector(xz_collectionAction) forControlEvents:UIControlEventTouchUpInside];

//    [collectionBtn setImage:kIMAGEMake(kHMD("live_top_follow_bg")) forState:UIControlStateNormal];

    [containerView addSubview:collectionBtn];
    self.qyParm_collectionButton = collectionBtn;

    
    collectionBtn.whc_Size(kScaleWidth(47), kScaleWidth(42)).whc_CenterYToView(0, qyParm_marqueeView).whc_LeftSpaceToView(0, qyParm_marqueeView);

    
    
    
    UIButton *qyParm_backButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyFunc_touchBack) imageName:@"navigationbar_back_white"];

    [self addSubview:qyParm_backButton];
    self.qyParm_backButton = qyParm_backButton;
    
    UIButton *qyParm_moreButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyFunc_touchMore) imageName:kHMD("room_navigationbar_more")];

    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;

    UIButton *qyParm_closeBtn = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyFunc_touchClose) imageName:kHMD("icon_down")];

    [self addSubview:qyParm_closeBtn];
    self.qyParm_closeButton = qyParm_closeBtn;


    CGFloat btnW = kScaleWidth(24);
    qyParm_moreButton.whc_RightSpace(kScaleWidth(10)).whc_TopSpace(kScaleWidth(35)).whc_Size(btnW, btnW);
    qyParm_closeBtn.whc_CenterToView(CGPointZero, qyParm_moreButton).whc_Size(0, btnW);

    qyParm_backButton.whc_LeftSpace(kScaleWidth(12)).whc_CenterYToView(0, qyParm_hostImageView).whc_Size(btnW, btnW);
    
    
   
    
    
    UIView *qyParm_topView = [UIView new];
    [self addSubview:qyParm_topView];
    NSArray *imgNameArr = @[kHMD("live_top_rank_bg1"),kHMD("live_top_rank_bg2"),kHMD("live_top_rank_bg3")];

    NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];


    
    CGFloat topW = kScaleWidth(34);
    CGFloat topH = kScaleWidth(35.5);
    CGFloat left = kScaleWidth(1);
    for (int i = 10; i<13; i++) {
        UIImageView *qyParm_img = [UIImageView new];
        qyParm_img.tag = i;
        qyParm_img.layer.masksToBounds = true;
        qyParm_img.layer.cornerRadius = kScaleWidth(16);
        qyParm_img.image = kIMAGEMake(imgNameArr2[i-10]);
        [qyParm_topView addSubview:qyParm_img];
        qyParm_img.whc_LeftSpace(left).whc_CenterY(kScaleWidth(1.5)).whc_Size(kScaleWidth(32), kScaleWidth(32));
        
        UIImageView *img2 = [UIImageView new];
        img2.tag = i+100;
        img2.image = kIMAGEMake(imgNameArr[i-10]);
        [qyParm_topView addSubview:img2];
        img2.whc_CenterToView(CGPointZero, qyParm_img).whc_Size(topW, topH);

        left += kScaleWidth(39.5);
    }
    self.qyParm_topHeadView = qyParm_topView;
    [qyParm_topView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:qyParm_MCORoomLiveClickRankRouter];
    }]];
    
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:111]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:11]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:110]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:10]];

    
//    qyParm_topView.whc_TopSpaceToView(kScaleWidth(10), qyParm_moreButton).whc_RightSpace(kScaleWidth(10)).whc_Size(kScaleWidth(70), kScaleWidth(25));
    
    qyParm_topView.whc_CenterYToView(kScaleWidth(0), qyParm_moreButton).whc_RightSpaceToView(kScaleWidth(8), qyParm_moreButton).whc_Size(kScaleWidth(34 * 3 + 5.5 * 2 + 1), kScaleWidth(35.5));
    
//    QYCLA_BUserImageView *cpimg1 = [[QYCLA_BUserImageView alloc]init];
//    [self addSubview:cpimg1];
//    cpimg1.whc_Size(kScaleWidth(28), kScaleWidth(28)).whc_RightSpace(kScaleWidth(40)).whc_CenterYToView(0, qyParm_moreButton);
//
//    UIImageView *cpimg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("cp_head_none"))];
//
//    [self addSubview:cpimg];
//    cpimg.whc_CenterToView(CGPointZero, cpimg1).whc_Size(kScaleWidth(34), kScaleWidth(34));
//    self.qyParm_cpBgImg = cpimg;
//    self.qyParm_cpUserImg = cpimg1;
//    cpimg.userInteractionEnabled = true;
//    [cpimg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
//        [QYCLA_MGJRouter openURL:qyParm_MCORoomLiveClickCPRight];
//    }]];
//    cpimg1.layer.cornerRadius = kScaleWidth(14);
//    cpimg1.layer.masksToBounds = true;

    
    
    MJWeakSelf
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOLiveRoomRefreshHeadRankRouter toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *topHead = [userInfo valueForKey:kHMD("topHead")];

        [weakSelf qyFunc_dSettopHeadView:topHead];
        
//        YZEVoiceRoomCPModel *model = [userInfo valueForKey:kHMD("likeCp")];
//        [weakSelf sweet_refreshCP:model];
    }];

}

//- (void)sweet_refreshCP:(YZEVoiceRoomCPModel *)model{
//    self.qyParm_baseModel.like_cp = model;
//    if (model.cp_user_id.isNotBlank&&![model.cp_user_id isEqualToString:@"0"]) {
//        [self.qyParm_cpBgImg setImage:kIMAGEMake(kHMD("cp_seat_bg"))];
//        [self.qyParm_cpUserImg qyFunc_setImageWithUrl:model.cp_user_avatar];
//    }else{
//        [self.qyParm_cpBgImg setImage:kIMAGEMake(kHMD("cp_head_none"))];
//        [self.qyParm_cpUserImg setImage:[UIImage new]];
//    }
//}



- (void)qyFunc_dSettopHeadView:(NSString *)week_rank_top_avatar{
    if (!week_rank_top_avatar.isNotBlank) {
        return;
    }
    NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];

    for (int i = 10; i<13; i++) {
        UIImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
        img1.image = kIMAGEMake(imgNameArr2[i-10]);
    }
    NSArray *strArr = [week_rank_top_avatar componentsSeparatedByString:@","];




    for (int i = 10; i< strArr.count+10; i++) {
        UIImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
        [img1 qyFunc_setImageWithUrl:strArr[i-10]];
        

    }
}

- (void)qyFunc_touchClose {
    [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
}

- (void)qyFunc_touchMore {
    [QYCLA_MGJRouter openURL:kHMD("room_base_click_nav_more")];

}

- (void)qyFunc_deallocView {
    [self.qyParm_marqueeView qyFunc_deallocView];
    [self.qyParm_liveTimer invalidate];
    self.qyParm_liveTimer = nil;
    [self.qyParm_emtionTimer invalidate];
    self.qyParm_emtionTimer = nil;

    kRemove_Observer(self);
}


- (void)qyFunc_touchCollection {
    
    if (self.qyParm_baseModel.is_collect == YES) {
        
        [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
            self.qyParm_baseModel.user_follow_flg = @"N";




            
            [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        }];
        
    } else {
        [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
            self.qyParm_baseModel.user_follow_flg = @"Y";




            
            [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        }];
        
    }
  
}


- (void)EmtionTimerAction {
    _qyParm_emtionCount --;
    if (_qyParm_emtionCount == 0) {
        [self.animatedImageView stopAnimating];
        self.animatedImageView.hidden = true;
        [self.qyParm_emtionTimer invalidate];
        self.qyParm_emtionTimer = nil;
    }
}

- (void)CountdownAction {
    _qyParm_countNum++;
    NSInteger hour = _qyParm_countNum / 3600;
    NSInteger minute = _qyParm_countNum / 60  % 60;
    NSInteger second = _qyParm_countNum % 60;
    
    self.qyParm_inLiveLabel.text = [NSString stringWithFormat:@"直播中：%02ld:%02ld:%02ld",hour, minute, second];

}


- (YYTimer *)qyParm_liveTimer {
    if (!_qyParm_liveTimer) {
        _qyParm_liveTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(CountdownAction) repeats:true];
    }
    return _qyParm_liveTimer;
}
- (YYTimer *)qyParm_emtionTimer {
    if (!_qyParm_emtionTimer) {
        _qyParm_emtionCount = 3;
        _qyParm_emtionTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(EmtionTimerAction) repeats:true];
    }
    return _qyParm_emtionTimer;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    
}



- (CGRect)qyFunc_getHostSeatFrame {
    CGRect rect = [self convertRect:self.containerView.frame toView:self.superview];
    CGRect rect2 = [self convertRect:self.qyParm_hostImageView.frame toView:self.superview];

    return CGRectMake(rect.origin.x+rect2.origin.x , rect2.origin.y, rect2.size.width, rect2.size.height);
    
}
@end
