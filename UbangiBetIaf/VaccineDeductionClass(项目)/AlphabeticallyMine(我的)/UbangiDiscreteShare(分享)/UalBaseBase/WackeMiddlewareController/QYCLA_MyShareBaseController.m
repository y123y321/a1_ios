
#import "QYCLA_MyShareBaseController.h"
#import "QYCLA_MyShareModel.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_MyInvitationController.h"
#import "QYCLA_MyShareJoinController.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_ShareQrCodeController.h"
#import "QYCLA_ShareView.h"
@interface QYCLA_MyShareBaseController ()
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIImageView *qyParm_bannerImageView;
@property (nonatomic, weak) QYCLA_MyInvitationController *qyParm_myInvitation;
@property (nonatomic, weak) QYCLA_MyShareJoinController *qyParm_shareJoin;
@property (nonatomic, assign) CGFloat qyParm_shareJoinHeight;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_shareButton;
@property (nonatomic, strong) QYCLA_MyShareModel *qyParm_shareModel;
@property (nonatomic, weak) QYCLA_ShareView *qyParm_shareView;

@end

@implementation QYCLA_MyShareBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"邀请好友";
    self.view.backgroundColor = kBackgroundColor;
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpView];
}

- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    scrollView.backgroundColor = kColor(0xfae6ff);
    scrollView.showsVerticalScrollIndicator = NO;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    UIImageView *qyParm_bannerImageView = [[UIImageView alloc] init];
    qyParm_bannerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_banner")];

    [scrollView addSubview:qyParm_bannerImageView];
    self.qyParm_bannerImageView = qyParm_bannerImageView;
    
    
    
    
    
    QYCLA_MyInvitationController *qyParm_myInvitation = [[QYCLA_MyInvitationController alloc] init];
    [scrollView addSubview:qyParm_myInvitation];
    self.qyParm_myInvitation = qyParm_myInvitation;
    
    
    QYCLA_MyShareJoinController *qyParm_shareJoin = [[QYCLA_MyShareJoinController alloc] init];
    [scrollView addSubview:qyParm_shareJoin];
    self.qyParm_shareJoin = qyParm_shareJoin;
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.text = [NSString stringWithFormat:@"*活动最终解释权归%@官方所有",kPRODUCTNAME];
    qyParm_tipsLabel.textColor = kTitleColor999;
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    [scrollView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
    
    QYCLA_GradientButton *qyParm_shareButton = [[QYCLA_GradientButton alloc] init];
    qyParm_shareButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_shareButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_shareButton setTitle:@"立即分享" forState:UIControlStateNormal];
    [qyParm_shareButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_shareButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_shareButton addTarget:self action:@selector(qyFunc_touchShare) forControlEvents:UIControlEventTouchUpInside];
    [scrollView addSubview:qyParm_shareButton];
    self.qyParm_shareButton = qyParm_shareButton;
}


- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/inviteInfo") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_MyShareModel *qyParm_shareModel = [QYCLA_MyShareModel qyFunc_modelWithJson:data];
        self.qyParm_shareModel = qyParm_shareModel;

        
        [self.qyParm_myInvitation qyFunc_updateViewWithModel:qyParm_shareModel];
        
        
        NSMutableArray *templeArray = [NSMutableArray array];
        CGFloat temple = OTHER_HEIGHT;
        for (YZEMyShareRuleModel *model in qyParm_shareModel.rule) {
            
            YZEMyShareJoinLayout *layout = [[YZEMyShareJoinLayout alloc] init];
            
            [layout qyFunc_layoutWithModel:model];
            
            [templeArray addObject:layout];
            
            temple += layout.cellHeight;
        }
        
        self.qyParm_shareJoinHeight = temple;
        
        [self.qyParm_shareJoin qyFunc_updateViewWithArray:[templeArray copy]];
        
        [self viewDidLayoutSubviews];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)qyFunc_touchShare {
    
    self.qyParm_shareView.qyParm_baseModel = self.qyParm_shareModel.share;
    [self.qyParm_shareView qyFunc_showView];
    
    kWeakObj(self);
    self.qyParm_shareView.qyParm_shareSuccessHandler = ^(NSString * _Nonnull type) {
        kStrongObj(self);
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"category"] = kHMD("download");



        parameters[kHMD("method")] = type;


   
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/shareSuccess") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
           
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    };
    
    
}

- (QYCLA_ShareView *)qyParm_shareView {
    
    if (!_qyParm_shareView) {
        QYCLA_ShareView *qyParm_shareView = [[QYCLA_ShareView alloc] init];
        qyParm_shareView.frame = self.view.bounds;
        [self.view addSubview:qyParm_shareView];
        _qyParm_shareView = qyParm_shareView;
    }
    return _qyParm_shareView;
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    self.scrollView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kHeight-kNavigationBarHeight);
    
    CGFloat bannerImageViewX = 0;
    CGFloat bannerImageViewY = 0;
    CGFloat bannerImageViewW = self.view.width - bannerImageViewX * 2;
    CGFloat bannerImageViewH = kScaleWidth(299);
    self.qyParm_bannerImageView.frame = CGRectMake(bannerImageViewX, bannerImageViewY, bannerImageViewW, bannerImageViewH);
    
    
    
    
    CGFloat myInvitationX = 0;
    CGFloat myInvitationY = kScaleWidth(240);
    CGFloat myInvitationW = self.scrollView.width - myInvitationX * 2;
    CGFloat myInvitationH = kScaleWidth(141);
    self.qyParm_myInvitation.frame = CGRectMake(myInvitationX, myInvitationY, myInvitationW, myInvitationH);
    
    
    CGFloat shareJoinX = 0;
    CGFloat shareJoinY = self.qyParm_myInvitation.bottom + kScaleWidth(23);
    CGFloat shareJoinW = self.scrollView.width - shareJoinX * 2;
    CGFloat shareJoinH = self.qyParm_shareJoinHeight;
    self.qyParm_shareJoin.frame = CGRectMake(shareJoinX, shareJoinY, shareJoinW, shareJoinH);

    CGFloat tipsLabelX = kMargin16;
    CGFloat tipsLabelY = self.qyParm_shareJoin.bottom + kScaleWidth(14);
    CGFloat tipsLabelW = (self.scrollView.width - tipsLabelX * 2);
    CGFloat tipsLabelH = kScaleWidth(14);
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);


    CGFloat shareButtonX = kScaleWidth(18);
    CGFloat shareButtonY = self.qyParm_tipsLabel.bottom + kScaleWidth(35);
    CGFloat shareButtonW = self.scrollView.width - shareButtonX * 2;
    CGFloat shareButtonH = kScaleWidth(35);
    self.qyParm_shareButton.frame = CGRectMake(shareButtonX, shareButtonY, shareButtonW, shareButtonH);
    [self.qyParm_shareButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_shareButton.height * 0.5];
    

    
    
    self.scrollView.contentSize = CGSizeMake(0, MAX(self.view.height-kNavigationBarHeight, self.qyParm_shareButton.bottom + kScaleWidth(37) + kSafeAreaBottomHeight));
    
}

@end
