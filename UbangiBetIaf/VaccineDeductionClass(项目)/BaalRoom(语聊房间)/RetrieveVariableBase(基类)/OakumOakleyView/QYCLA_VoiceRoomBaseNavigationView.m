
#import "QYCLA_VoiceRoomBaseNavigationView.h"

#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_MarqueeView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_VoiceRoomBaseNavigationView ()
@property (nonatomic, weak) UIButton *qyParm_backButton;
@property (nonatomic, weak) UIButton *qyParm_moreButton;

@property (nonatomic, weak) UIButton *qyParm_collectionButton;
@property (nonatomic, weak) QYCLA_MarqueeView *qyParm_marqueeView;
@property (nonatomic, weak) UIImageView *qyParm_lockImageView;


@property (nonatomic, weak) UILabel *qyParm_idLabel;
@property (nonatomic, weak) UILabel *qyParm_onlineLabel;
@property (nonatomic, weak) UILabel *qyParm_contributionLabel;

@property (nonatomic, weak) UIView *qyParm_topHeadView;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end

@implementation QYCLA_VoiceRoomBaseNavigationView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addRouter];
    }
    return self;
}


- (void)qyFunc_addRouter {
    

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_cancleFollow) name:qyParm_MCOVoiceRoomCancelFollowRoomNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_followRoom) name:qyParm_MCOVoiceRoomFollowRoomSuccessNotification object:nil];
    

    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOLiveRoomRefreshHeadRankRouter toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *topHead = [userInfo valueForKey:kHMD("topHead")];
        NSString *total_rich = [userInfo valueForKey:kHMD("total_rich")];

        [weakSelf qyFunc_dSettopHeadView:topHead :total_rich];
    }];

}

- (void)qyFunc_setUpView {
    
    
    QYCLA_MarqueeView *qyParm_marqueeView = [[QYCLA_MarqueeView alloc] init];
    qyParm_marqueeView.qyParm_textFont = kGlobelRegularFont(10);
    qyParm_marqueeView.textAlignment = NSTextAlignmentLeft;
    
    [self addSubview:qyParm_marqueeView];
    self.qyParm_marqueeView = qyParm_marqueeView;
    
    
    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_lock")];

    [self addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;
    
    
    
    
    
    
    UIButton *qyParm_backButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyFunc_touchBack) imageName:@"navigationbar_back_white"];

    [self addSubview:qyParm_backButton];
    self.qyParm_backButton = qyParm_backButton;
    
    UIButton *qyParm_moreButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyFunc_touchMore) imageName:kHMD("homepage_more_white")];

    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    UIButton *collectionBtn = [UIButton new];
    [collectionBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(34), kScaleWidth(24))] forState:UIControlStateNormal];
    [collectionBtn setTitle:@"收藏" forState:UIControlStateNormal];
    [collectionBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    [collectionBtn.titleLabel setFont:kGlobelMediumFont(10)];
    [collectionBtn addTarget:self action:@selector(xz_collectionAction) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:collectionBtn];
    self.qyParm_collectionButton = collectionBtn;
    
    [qyParm_backButton setEnlargeEdgeWithTop:8 right:8 bottom:8 left:8];
    [qyParm_moreButton setEnlargeEdgeWithTop:8 right:8 bottom:8 left:8];

    UIImageView *starsImg = [UIImageView new];
    starsImg.layer.cornerRadius = kScaleWidth(3);
    starsImg.layer.masksToBounds = true;
    [self addSubview:starsImg];
    
    self.qyParm_imNetStatusImageView = starsImg;
    
    UILabel *qyParm_onlineLabel = [UILabel newLabByColor:kRGBColor(0xffffff, 0.6) font:kGlobelMediumFont(10)];
    self.qyParm_onlineLabel = qyParm_onlineLabel;
    [self addSubview:qyParm_onlineLabel];
    
    
    UIImageView *idiImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_navigationbar_id"))];

    [self addSubview:idiImg];
    
    UILabel *qyParm_idLabel = [UILabel newLabByColor:kRGBColor(0xFFFFFF, 0.7) font:kGlobelMediumFont(10)];
    [self addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;

    UILabel *qyParm_contributionLabel = [UILabel newLabByColor:kRGBColor(0xFFFFFF, 0.7) font:kGlobelMediumFont(10)];
    qyParm_contributionLabel.userInteractionEnabled = YES;
    [self addSubview:qyParm_contributionLabel];
    self.qyParm_contributionLabel = qyParm_contributionLabel;
    
    [qyParm_contributionLabel addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewContributionRankRouter];
    }]];
    
    CGFloat space = kScaleWidth(12);;
    CGFloat moreW = kScaleWidth(24);
    qyParm_backButton.whc_LeftSpace(space).whc_Size(moreW, moreW).whc_CenterY(0);
    qyParm_moreButton.whc_RightSpace(space).whc_Size(moreW, moreW).whc_CenterY(0);

    

    starsImg.whc_Size(kScaleWidth(6), kScaleWidth(6)).whc_TopSpaceEqualViewOffset(qyParm_backButton, kScaleWidth(2)).whc_LeftSpaceToView(kScaleWidth(4), qyParm_backButton);

    qyParm_onlineLabel.whc_CenterYToView(0, starsImg).whc_LeftSpaceToView(2, starsImg);
    
    qyParm_lockImageView.whc_LeftSpaceToView(0, qyParm_onlineLabel).whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_CenterYToView(0, qyParm_onlineLabel);
    
    idiImg.whc_BottomSpaceEqualViewOffset(qyParm_backButton, 0).whc_LeftSpaceEqualView(starsImg).whc_Size(space, space);
    
    qyParm_idLabel.whc_LeftSpaceToView(2, idiImg).whc_CenterYToView(0, idiImg);
    qyParm_contributionLabel.whc_LeftSpaceToView(0, qyParm_idLabel).whc_CenterYToView(0, idiImg);
    
    collectionBtn.whc_CenterY(0).whc_LeftSpaceToView(3, qyParm_marqueeView);

    
    
    UIView *qyParm_topView = [UIView new];
    [self addSubview:qyParm_topView];
    NSArray *imgNameArr = @[kHMD("live_top_rank_bg1"),kHMD("live_top_rank_bg2"),kHMD("live_top_rank_bg3")];

    NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];

    CGFloat topW = kScaleWidth(26);
    CGFloat left = 0;
    for (int i = 10; i<13; i++) {
        QYCLA_BUserImageView *qyParm_img = [QYCLA_BUserImageView new];
        qyParm_img.contentMode = UIViewContentModeScaleAspectFill;

        qyParm_img.tag = i;
        qyParm_img.layer.masksToBounds = true;
        qyParm_img.layer.cornerRadius = kScaleWidth(12);
        qyParm_img.image = kIMAGEMake(imgNameArr2[i-10]);
        [qyParm_topView addSubview:qyParm_img];
        qyParm_img.whc_LeftSpace(left).whc_CenterY(0).whc_Size(kScaleWidth(24), kScaleWidth(24));
        
        QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
        img2.contentMode = UIViewContentModeScaleAspectFill;

        img2.tag = i+100;
        img2.image = kIMAGEMake(imgNameArr[i-10]);
        [qyParm_topView addSubview:img2];
        img2.whc_CenterToView(CGPointZero, qyParm_img).whc_Size(topW, topW);

        left += kScaleWidth(26 +4);
    }
    self.qyParm_topHeadView = qyParm_topView;
    [qyParm_topView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewContributionRankRouter];
    }]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:111]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:11]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:110]];
    [self.qyParm_topHeadView bringSubviewToFront:[self.qyParm_topHeadView viewWithTag:10]];
    
    qyParm_topView.whc_RightSpaceToView(3, qyParm_moreButton).whc_CenterY(0).whc_Width(kScaleWidth(95)).whc_Height(kScaleWidth(26));
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    self.qyParm_lockImageView.whc_Width(![self.qyParm_baseModel.room_auth_flg isEqualToString:@"Y"]?0:kScaleWidth(12));


    
    self.qyParm_marqueeView.qyParm_marqueeTextArray = @[qyParm_baseModel.room_name];
    self.qyParm_collectionButton.hidden = self.qyParm_baseModel.is_collect;

    
    self.qyParm_onlineLabel.text = qyParm_baseModel.room_online_count;
    self.qyParm_idLabel.text = [NSString stringWithFormat:@"%@", qyParm_baseModel.room_number];
    self.qyParm_contributionLabel.text = kstrForMat(@" | 贡献 ", self.qyParm_baseModel.room_total_rich);
    [self qyFunc_dSettopHeadView:qyParm_baseModel.week_rank_top_avatar :qyParm_baseModel.room_total_rich];

    [self setNeedsLayout];
    [self layoutIfNeeded];
    

}


- (void)qyFunc_dSettopHeadView:(NSString *)week_rank_top_avatar :(NSString *)rich{
    
    if([rich integerValue] >= [self.qyParm_baseModel.room_total_rich integerValue]){
        self.qyParm_baseModel.room_total_rich = rich;
        self.qyParm_contributionLabel.text = kstrForMat(@" | 贡献 ", rich);
    }
    
    [self qyFunc_dSettopHeadView:week_rank_top_avatar];
}
- (void)qyFunc_dSettopHeadView:(NSString *)week_rank_top_avatar{
    if (!week_rank_top_avatar.isNotBlank) {
        return;
    }
    NSArray *strArr = [week_rank_top_avatar componentsSeparatedByString:@","];

    NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];

    for (int i = 10; i<13; i++) {
        UIImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
        img1.contentMode = UIViewContentModeScaleAspectFill;

        img1.image = kIMAGEMake(imgNameArr2[i-10]);
    }
    for (int i = 10; i< strArr.count+10; i++) {
        QYCLA_BUserImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
        img1.contentMode = UIViewContentModeScaleAspectFill;

        [img1 qyFunc_setImageWithUrl:strArr[i-10]];
    }
}


- (void)xz_collectionAction {
    if (self.qyParm_baseModel.is_collect == YES) {
        
        [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
        }];
        
    } else {
        [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
        }];
        
    }
    
}

- (void)qyFunc_cancleFollow {
    
    self.qyParm_baseModel.collect_flg = @"N";




    
    self.qyParm_collectionButton.hidden = NO;
    
}

- (void)qyFunc_followRoom {
    
    self.qyParm_baseModel.collect_flg = @"Y";





    self.qyParm_collectionButton.hidden = YES;
}


- (void)qyFunc_touchBack {
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomShrinkRouter];
    
}

- (void)qyFunc_touchMore {
    [QYCLA_MGJRouter openURL:kHMD("room_base_click_nav_more")];

}

- (void)qyFunc_deallocView {
    [self.qyParm_marqueeView qyFunc_deallocView];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)qyFunc_touchCollection {
    
    if (self.qyParm_baseModel.is_collect == YES) {
        
        [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
            self.qyParm_baseModel.collect_flg = @"N";




            
            [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        }];
        
    } else {
        [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
            
            self.qyParm_baseModel.collect_flg = @"Y";




            
            [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        }];
        
    }
  
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    

    
    

    CGFloat maxWidth = kWidth - kScaleWidth(130 + 70) - CGRectGetMaxX(self.qyParm_lockImageView.frame);

    CGFloat marqueeViewY = self.qyParm_onlineLabel.mj_y;
    CGFloat marqueeViewW = maxWidth;
    CGFloat marqueeViewH = self.qyParm_onlineLabel.height;
    CGFloat marqueeViewX = CGRectGetMaxX(self.qyParm_lockImageView.frame) + 4;
    self.qyParm_marqueeView.frame = CGRectMake(marqueeViewX, marqueeViewY, marqueeViewW, marqueeViewH);



}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
