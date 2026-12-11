
#import "QYCLA_XZMineView.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_SPButton.h"
#import "QYCLA_XZMineMoreView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CustomButton.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_SignInPopView.h"


@interface QYCLA_XZMineView ()

@property (nonatomic, weak) UIImageView *avatarImgBg;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;

@property (nonatomic,strong) UIVisualEffectView *effectV;

@property (nonatomic, weak) YYLabel *qyParm_nicknameLabel;
@property (nonatomic, weak) YYLabel *qyParm_userNumLabel;
@property (nonatomic, weak) UIButton *qyParm_editButton;

//等级图标
@property (nonatomic, strong) UIImageView *qyParm_jwImgView;

//男女
@property (nonatomic, strong) UIImageView * sexImg;
//@property (nonatomic, strong) UILabel * sexLab;

@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, weak) QYCLA_SPButton *qyParm_userInfoButton;

@property (nonatomic, weak) UIButton *qyParm_followButton;
@property (nonatomic, weak) UIButton *qyParm_fansButton;
@property (nonatomic, weak) UIButton *qyParm_dynamicButton;

@property (nonatomic, weak) UIButton *qyParm_collectButton;


@property (nonatomic, weak) UIButton *qyParm_oderButton;
@property (nonatomic, weak) UIButton *qyParm_startLiveButton;


@property (nonatomic, strong) QYCLA_GradientView *diamondView;
@property (nonatomic, strong) QYCLA_GradientView *cointView;

@property (nonatomic, strong) QYCLA_XZMineMoreView *qyParm_moreView;

@end



@implementation QYCLA_XZMineView
- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    MJWeakSelf;
    UIView *qyParm_headerView = [[UIView alloc] init];
    qyParm_headerView.backgroundColor = kBackgroundColor;
    [self addSubview:qyParm_headerView];
    [qyParm_headerView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIImageView *avatarImgBg = [[UIImageView alloc] init];
    avatarImgBg.clipsToBounds = true;
    avatarImgBg.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_headerView addSubview:avatarImgBg];
    self.avatarImgBg = avatarImgBg;
    
    [avatarImgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.height.offset(kScaleWidth(280) + kNavigationBarHeight);
    }];
    
    [avatarImgBg addSubview:self.effectV];
    [self.effectV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(avatarImgBg);
    }];
  
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_headerView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    CGFloat avatarW = scale*kScaleWidth(60);
    [qyParm_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.width.offset(kScaleWidth(avatarW));
        make.left.offset(kScaleWidth(6));
        make.bottom.equalTo(avatarImgBg.mas_bottom).offset(-kScaleWidth(46));
    }];
    
    UIButton *signBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [signBtn setImage:[UIImage imageNamed:@"mine_edit_icon"] forState:UIControlStateNormal];
    [signBtn addTarget:self action:@selector(qyFunc_edit) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_headerView addSubview:signBtn];
    [signBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(10));
        make.width.height.offset(kScaleWidth(44));
        make.bottom.equalTo(qyParm_headerView.mas_top).offset(kNavigationBarHeight);
    }];
    
    
    QYCLA_SPButton *qyParm_userInfoButton = [[QYCLA_SPButton alloc] initWithImagePosition:SPButtonImagePositionRight];
    qyParm_userInfoButton.tag = YZEMineHeaderUserInfo;
    [qyParm_userInfoButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_userInfoButton setTitle:@"个人主页" forState:UIControlStateNormal];
    [qyParm_userInfoButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    qyParm_userInfoButton.titleLabel.font = kGlobelMediumFont(14);
    qyParm_userInfoButton.backgroundColor = [UIColor ls_colorWithHexString:@"#000000" alpha:0.5];
    [qyParm_headerView addSubview:qyParm_userInfoButton];
    self.qyParm_userInfoButton = qyParm_userInfoButton;
    
    kCornerViewBorderRadius(qyParm_userInfoButton, kScaleWidth(19), kScaleWidth(1), kWhiteColor);
    [qyParm_userInfoButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(kScaleWidth(16));
        make.bottom.equalTo(qyParm_avatarView.mas_top).offset(kScaleWidth(19));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(38)));
    }];
    
    UILabel *idleftLabel = [[UILabel alloc] init];
    idleftLabel.text = @"ID";
    idleftLabel.textAlignment = NSTextAlignmentCenter;
    idleftLabel.font = kGlobelSemiboldFont(12);
    idleftLabel.textColor = kWhiteColor;
    [qyParm_headerView addSubview:idleftLabel];
    [idleftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_avatarView).offset(kScaleWidth(12));
        make.top.equalTo(qyParm_avatarView.mas_bottom).offset(kScaleWidth(4));
    }];
    
    YYLabel *qyParm_idLabel = [[YYLabel alloc] init];
    qyParm_idLabel.textColor = kWhiteColor;
    qyParm_idLabel.font = kGlobelRegularFont(12);
    [qyParm_headerView addSubview:qyParm_idLabel];
    self.qyParm_userNumLabel = qyParm_idLabel;
    [self.qyParm_userNumLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(idleftLabel);
        make.left.equalTo(idleftLabel.mas_right).offset(kScaleWidth(3));
        make.height.mas_equalTo(kScaleWidth(18.5));
    }];
    
    UIButton *copybut = [UIButton new];
    [copybut addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        UIPasteboard * pastboard = [UIPasteboard generalPasteboard];
        pastboard.string = qyParm_idLabel.text;
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"复制了%@ID",kPRODUCTNAME]];
    }];
    [copybut setImage:kIMAGEMake(kHMD("icon_copy_white")) forState:UIControlStateNormal];
    [qyParm_headerView addSubview:copybut];
    [copybut mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_idLabel.mas_right).offset(kScaleWidth(5));
        make.centerY.equalTo(qyParm_idLabel);
    }];
    [copybut setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    
    
    QYCLA_GradientView *cornerView = [[QYCLA_GradientView alloc] initWithFrame:CGRectZero];
    cornerView.qyParm_gradientType = YZEGradientTypeTopToBottom;
    cornerView.qyParm_gradientColorArrays = @[kColor(0xC9E8FF),kColor(0xF6F8FA)];
    cornerView.size = CGSizeMake(kWidth, kScaleWidth(230));
    [cornerView qyFunc_cornerByRoundingCorners:( UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(12)];
    [qyParm_headerView addSubview:cornerView];
    
    [cornerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(avatarImgBg.mas_bottom).offset(-kScaleWidth(20));
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(230));
      
    }];
    

    
    YYLabel *qyParm_nicknameLabel = [[YYLabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelSemiboldFont(17);
    [cornerView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    //用户昵称
    [qyParm_nicknameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(20));
        make.left.offset(kScaleWidth(16));
        make.height.offset(kScaleWidth(26));
    }];
    
    
    QYCLA_GradientButton *infoBtn = [[QYCLA_GradientButton alloc] init];
    infoBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    infoBtn.qyParm_gradientColorArrays = @[kColor(0x68E8FF),kColor(0x658EFF)];
    [infoBtn setTitle:@"编辑资料" forState:UIControlStateNormal];
    infoBtn.titleLabel.font = kGlobelMediumFont(11);
    [infoBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    infoBtn.tag = YZEMineHeaderEdit;
    [infoBtn addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [cornerView addSubview:infoBtn];
    [infoBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(16));
        make.width.offset(kScaleWidth(64));
        make.height.offset(kScaleWidth(24));
        make.centerY.equalTo(qyParm_nicknameLabel);
    }];
    kCornerViewBorderRadius(infoBtn, kScaleWidth(12), 0, UIColor.clearColor);
    
    [qyParm_headerView addSubview:self.sexImg];
    [self.sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(14));
        make.top.equalTo(qyParm_nicknameLabel.mas_bottom).offset(kScaleWidth(10));
        make.left.equalTo(qyParm_nicknameLabel);
    }];
    
    //等级的图标
    [qyParm_headerView addSubview:self.qyParm_jwImgView];
    [self.qyParm_jwImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.sexImg);
        make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(4));
        make.size.mas_equalTo(CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT));
    }];
    
    QYCLA_XZLevelLabelView *qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    [cornerView addSubview:qyParm_levelView];
    self.qyParm_levelView = qyParm_levelView;
    [qyParm_levelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_jwImgView.mas_right).offset(kScaleWidth(4));
        make.centerY.equalTo(self.sexImg);
    }];
    
    UIView *qyParm_functionView = [[UIView alloc] init];
    [cornerView addSubview:qyParm_functionView];
    [qyParm_functionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.sexImg.mas_bottom).offset(kScaleWidth(18));
        make.left.offset(0);
        make.right.offset(0);
        make.height.offset(kScaleWidth(55));
    }];
    
    //关注 粉丝 动态 收藏
    UIColor *defaultColor = kTitleColor222;
    UIButton *qyParm_followButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_followButton.titleLabel.numberOfLines = 0;
    qyParm_followButton.tag = YZEMineHeaderFollow;
    [qyParm_followButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    
    UIButton *qyParm_fansButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_fansButton.titleLabel.numberOfLines = 0;
    qyParm_fansButton.tag = YZEMineHeaderFans;
    [qyParm_fansButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_fansButton];
    self.qyParm_fansButton = qyParm_fansButton;
    
    UIButton *qyParm_dynamicButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_dynamicButton.titleLabel.numberOfLines = 0;
    qyParm_dynamicButton.tag = YZEMineHeaderDynamic;
    [qyParm_dynamicButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_dynamicButton];
    self.qyParm_dynamicButton = qyParm_dynamicButton;
    
    
    UIButton *qyParm_collectButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_collectButton.titleLabel.numberOfLines = 0;
    qyParm_collectButton.tag = YZEMineHeaderCollection;
    [qyParm_collectButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_collectButton];
    self.qyParm_collectButton = qyParm_collectButton;
    
    [qyParm_functionView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(8) leadSpacing:kScaleWidth(16) tailSpacing:kScaleWidth(50)];
    [qyParm_functionView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(55));
        make.centerY.equalTo(qyParm_functionView);
    }];
    
    qyParm_followButton.backgroundColor = kWhiteColor;
    qyParm_fansButton.backgroundColor = kWhiteColor;
    qyParm_dynamicButton.backgroundColor = kWhiteColor;
    qyParm_collectButton.backgroundColor = kWhiteColor;
    kCornerViewBorderRadius(qyParm_followButton, kScaleWidth(13), 0, UIColor.clearColor);
    kCornerViewBorderRadius(qyParm_fansButton, kScaleWidth(13), 0, UIColor.clearColor);
    kCornerViewBorderRadius(qyParm_dynamicButton, kScaleWidth(13), 0, UIColor.clearColor);
    kCornerViewBorderRadius(qyParm_collectButton, kScaleWidth(13), 0, UIColor.clearColor);
    
    UIView * iconView= [[UIView alloc] init];
    [cornerView addSubview:iconView];
    [iconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.offset(0);
        make.height.offset(kScaleWidth(100));
    }];
    
    NSArray *centArr1 = @[kHMD("icon_me_adorn"),kHMD("icon_me_guild"),kHMD("page_icon_act"),kHMD("icon_me_task")];
    NSArray *centArr12 = @[@"装饰商城",@"我的公会",@"活动中心",@"任务中心"];

    for (int i = 0; i<centArr1.count; i++) {
        QYCLA_CustomButton *homeroom = [[QYCLA_CustomButton alloc] init];
        [homeroom setQyParm_customType:(YZECustomTypeTitleBottomImageTopCenter)];
        [homeroom setImage:kIMAGEMake(centArr1[i]) forState:UIControlStateNormal];
        [homeroom setTitle:centArr12[i] forState:(UIControlStateNormal)];
        [homeroom setTitleColor:kColor(0x4C4C4C) forState:UIControlStateNormal];
        homeroom.titleLabel.font = kGlobelRegularFont(13);
        [homeroom addTarget:self action:@selector(buttonClick:) forControlEvents:(UIControlEventTouchUpInside)];
        if (i == 0) {
            homeroom.tag = YZEMineHeaderDecoration;
        }else if (i == 1) {
            homeroom.tag = YZEMineHeaderGuild;
        }else if (i == 2){
            homeroom.tag = YZEMineHeaderActivityCenter;
        }else if (i == 3){
            homeroom.tag = YZEMineHeaderTask;
        }
        [iconView addSubview:homeroom];
    }
    
    [iconView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(5) leadSpacing:kScaleWidth(20) tailSpacing:kScaleWidth(20)];
    [iconView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(85));
        make.bottom.equalTo(iconView);
    }];
    
    
    UIButton *teQuanBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [teQuanBtn setBackgroundImage:[UIImage imageNamed:@"mine_tequan_button"] forState:UIControlStateNormal];
    [teQuanBtn addTarget:self action:@selector(buttonClick:) forControlEvents:(UIControlEventTouchUpInside)];
    teQuanBtn.tag = YZEMineHeaderTitleOfNobility;
    [qyParm_headerView addSubview:teQuanBtn];
    [teQuanBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cornerView.mas_bottom).offset(kScaleWidth(8));
        make.height.offset(kScaleWidth(48));
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
    }];
    

    
    UIView *cofig1View = [[UIView alloc] init];
    cofig1View.backgroundColor = kWhiteColor;
    cofig1View.layer.cornerRadius = kScaleWidth(12);
    cofig1View.layer.masksToBounds = true;
    [qyParm_headerView addSubview:cofig1View];
    
    
    [cofig1View mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(teQuanBtn.mas_bottom).offset(kScaleWidth(16));
        make.left.equalTo(qyParm_headerView).offset(kScaleWidth(16));
        make.right.equalTo(qyParm_headerView).offset(-kScaleWidth(16));
        make.height.offset(kScaleWidth(122));
    }];
    
    UILabel *myTitle = [[UILabel alloc] init];
    myTitle.text = @"我的钱包";
    myTitle.textColor = kColor(0x4C4C4C);
    myTitle.font = kGlobelMediumFont(15);
    [cofig1View addSubview:myTitle];
    [myTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.left.offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(24));
    }];
    
    [cofig1View addSubview:self.diamondView];
    [self.diamondView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(myTitle.mas_bottom).offset(kScaleWidth(12));
        make.left.equalTo(myTitle);
        make.height.offset(kScaleWidth(68));
    }];
    
    [cofig1View addSubview:self.cointView];
    [self.cointView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.diamondView);
        make.left.equalTo(self.diamondView.mas_right).offset(kScaleWidth(10));
        make.height.offset(kScaleWidth(68));
        make.right.offset(-kScaleWidth(12));
        make.width.equalTo(self.diamondView);
    }];
    
    
    QYCLA_XZMineMoreView *qyParm_moreView = [[QYCLA_XZMineMoreView alloc] init];
    qyParm_moreView.backgroundColor = kWhiteColor;
    [qyParm_headerView addSubview:qyParm_moreView];
    kCornerViewBorderRadius(qyParm_moreView, kScaleWidth(12), 0, UIColor.clearColor);
    [qyParm_moreView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cofig1View.mas_bottom).offset(kScaleWidth(12));
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.bottom.offset(-kScaleWidth(20));
    }];
    
    qyParm_moreView.qyParm_cilkBack = ^(NSString * _Nonnull title) {
        [weakSelf clickTitle:title];
    };
}

- (void)qyFunc_tapAvatar {
    
    UIButton *button = [[UIButton alloc] init];
    button.tag = YZEMineHeaderUserInfo;
    [self buttonClick:button];
}

- (void)buttonClick:(UIButton *)sender {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFuncMineViewDidTouchEventWithButtonType:)]) {
  
        [self.delegate qyFuncMineViewDidTouchEventWithButtonType:sender.tag];
    }
}

- (void)qyFunc_edit {
   
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/signinDetail") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *d = [responseObject valueForKey:@"d"];

        NSString *today_is_signin = [d valueForKey:kHMD("today_is_signin")];
        if ([today_is_signin isEqualToString:@"N"]) {
            [QYCLA_SignInPopView qyFunc_signinPopViewWithDic:[responseObject valueForKey:@"d"]];
        }else{
            [Toast showTipsViewWithString:@"今日已签到"];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
}


- (void)clickTitle:(NSString *)title {
    
    title = [title stringByReplacingOccurrencesOfString:@" " withString:@""];
    XZMineHeaderButtonType type;
    
    if ([title isEqualToString:@"活动中心"]) {
        type = YZEMineHeaderActivityCenter;
    }else if ([title isEqualToString:@"下单记录"]) {
        type = YZEMineHeaderOder;
    }else if ([title isEqualToString:@"任务中心"]) {
        type = YZEMineHeaderTask;
    } else if ([title isEqualToString:@"财富等级"]) {
        type = YZEMineHeaderRich;
    } else if ([title isEqualToString:@"魅力等级"]) {
        type = YZEMineHeaderCharm;
    } else if ([title isEqualToString:@"贵族特权"]) {
        type = YZEMineHeaderTitleOfNobility;
    } else if ([title isEqualToString:@"专属客服"]) {
        type = YZEMineHeaderHelp;
    } else if ([title isEqualToString:@"意见征集"]) {
        type = YZEMineHeaderOpinion;
    } else if ([title isEqualToString:@"通用设置"]) {
        type = YZEMineHeaderSetting;
    } else if ([title isEqualToString:kCoinName]) {
        type = YZEMineHeaderCoin;
    } else if ([title isEqualToString:@"上传领唱"]) {
        type = YZEMineHeaderLeadSinger;
    } else if ([title isEqualToString:kCoinNameTechnician]){
        type = YZEMineHeaderTechnician;
    }else if ([title isEqualToString:@"购买金币"]){
        type = YZEMineHeaderEarn;
    } else if ([title isEqualToString:@"购买钻石"]) {
        type = YZEMineHeaderWalltect;
    }else if ([title isEqualToString:@"主播认证"]) {
        type = YZEMineHeaderLiveCer;
    }else if ([title isEqualToString:@"主播中心"]){
        type = YZEMineHeaderLiveCerCenter;
    }else if ([title isEqualToString:@"粉丝团"]) {
        type = YZEMineHeaderFansTeam;
    }else if ([title isEqualToString:@"邀请好友"]){
        type = YZEMineHeaderInvite;
    }else if ([title isEqualToString:@"我的等级"]) {
        type = YZEMineHeaderLevel;
    }else if ([title isEqualToString:@"装扮商城"]) {
        type = YZEMineHeaderDecoration;
    }else if ([title isEqualToString:@"留声机"]) {
        type = YZEMineHeaderLsj;
    }else if ([title isEqualToString:@"我的工会"]){
        type = YZEMineHeaderGuild;
    }else if ([title isEqualToString:@"达人认证"]){
        type = YZEMineHeaderVerified;
    }else if([title isEqualToString:@"创建房间"]){
        type = YZEMineHeaderPersonal;
    }else{
        type = YZEMineHeaderUserInfo;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFuncMineViewDidTouchEventWithButtonType:)]) {
        [self.delegate qyFuncMineViewDidTouchEventWithButtonType:type];
    }
}




- (void)qyFunc_updateHeaderView {
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    [self.avatarImgBg qyFunc_setImageUserWithUrl:qyParm_userModel.user_avatar];
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:qyParm_userModel.user_avatar decorationUrl:qyParm_userModel.user_frame_source WithSvgaUrl:qyParm_userModel.user_avatar_frame_svga];
    
    if (qyParm_userModel.user_nobility_source.isNotBlank) {
        [self.qyParm_jwImgView qyFunc_setImageWithUrl:qyParm_userModel.user_nobility_source];
        [self.qyParm_jwImgView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.sexImg);
            make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(4));
            make.size.mas_equalTo(CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT));
        }];
    }else{
        [self.qyParm_jwImgView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.sexImg);
            make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(0));
            make.size.mas_equalTo(CGSizeMake(0, 0));
        }];
    }

 
    
    
    self.qyParm_nicknameLabel.text = qyParm_userModel.user_nickname;
    //男女
    self.sexImg.image = kIMAGEMake([qyParm_userModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    [self.qyParm_levelView setLevle:qyParm_userModel.user_rich_level qyParm_user_charm_level:qyParm_userModel.user_charm_level KnighthoodUrl:@"" titleUrl:qyParm_userModel.user_title_source];
    self.qyParm_levelView.whc_Size(self.qyParm_levelView.size.width, self.qyParm_levelView.size.height);
    
    //ID 靓号 复制
    UIFont *numIdFont = kGlobelRegularFont(12);
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
    NSMutableAttributedString *numId = [[NSMutableAttributedString alloc] init];
    if ([qyParm_userModel.user_number qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:numIdFont alignment:YYTextVerticalAlignmentCenter];
        [numId appendAttributedString:attachText];
        [numId appendAttributedString:blank];
    }
    
    [numId yy_appendString:kstrForMat(kHMD(""), qyParm_userModel.user_number)];
    numId.yy_color = kWhiteColor;
    numId.yy_font = numIdFont;
    self.qyParm_userNumLabel.attributedText = numId;
     
    [self qyFunc_setButtonArributedWithButton:self.qyParm_followButton totalString:@"关注\n" rangeString:qyParm_userModel.user_follow_total];
    [self qyFunc_setButtonArributedWithButton:self.qyParm_fansButton totalString:@"粉丝\n" rangeString:qyParm_userModel.user_fans_total];
    [self qyFunc_setButtonArributedWithButton:self.qyParm_dynamicButton totalString:@"动态\n" rangeString:qyParm_userModel.user_posts_total];
    [self qyFunc_setButtonArributedWithButton:self.qyParm_collectButton totalString:@"收藏\n" rangeString:qyParm_userModel.user_room_collect_total];
    
    
    UILabel *countLabel = (UILabel *)[self.diamondView viewWithTag:100000];
    countLabel.text = [self backCoin];
    UILabel *dotCountLabel = (UILabel *)[self.cointView viewWithTag:100000];
    dotCountLabel.text = [NSString stringWithFormat:@"%.2f",[[QYCLA_UserDefaults qyFunc_getUserModel].user_dot doubleValue]];
    
}
- (NSString *)backCoin {
//    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue > 10000000) {
//        NSDecimalNumber *num1 = [NSDecimalNumber decimalNumberWithString:[NSString stringWithFormat:@"%.0f", [QYCLA_UserDefaults qyFunc_getUserModel].user_coin.intValue * 1.0 / 10000]];
//           NSDecimalNumberHandler *numHandler = [NSDecimalNumberHandler decimalNumberHandlerWithRoundingMode:NSRoundDown scale:2 raiseOnExactness:NO raiseOnOverflow:NO raiseOnUnderflow:NO raiseOnDivideByZero:NO];
//           NSString *str1 = [[num1 decimalNumberByRoundingAccordingToBehavior:numHandler] stringValue];
//        return [NSString stringWithFormat:@"%@w", str1];
//    }else{
        return [NSString stringWithFormat:@"%.0f",floor([[QYCLA_UserDefaults qyFunc_getUserModel].user_coin doubleValue])];
//    }
//    else if ([QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue > 10000){
//
//        return [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin qyFunc_getPriceTwoFloat];
//    }else{
//        return [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;;
//    }
}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:totalString attributes:@{NSFontAttributeName : kGlobelRegularFont(10), NSForegroundColorAttributeName : kColor(0x9294AB)}];
    
    NSAttributedString *time = [[NSAttributedString alloc] initWithString:rangeString attributes:@{NSFontAttributeName : kGlobelRegularFont(13), NSForegroundColorAttributeName : kTitleColor222}];
    [title appendAttributedString:time];
    
    NSMutableParagraphStyle *paraStyle = [[NSMutableParagraphStyle alloc] init];
    paraStyle.lineSpacing = kScaleWidth(2);
    paraStyle.alignment = NSTextAlignmentLeft;
    [title addAttributes:@{NSParagraphStyleAttributeName:paraStyle} range:NSMakeRange(0, title.length)];
    [button setAttributedTitle:title forState:UIControlStateNormal];
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    [button setTitleEdgeInsets:UIEdgeInsetsMake(0, kScaleWidth(8), 0, 0)];
}

#pragma mark 懒加载
-(QYCLA_GradientView *)diamondView{
    if (!_diamondView){
        _diamondView = [[QYCLA_GradientView alloc] init];
        _diamondView.qyParm_gradientType = YZEGradientTypeLeftToRight;
        _diamondView.qyParm_gradientColorArrays = @[[UIColor ls_colorWithHexString:@"#D1CDFF" alpha:1],[UIColor ls_colorWithHexString:@"#F0EAFF" alpha:1]];
        _diamondView.layer.cornerRadius = kScaleWidth(12);
        _diamondView.layer.masksToBounds = true;
        
        
        UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"mine_qiaobao_bg"]];
        [_diamondView addSubview:img];
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.bottom.offset(0);
            make.width.offset(kScaleWidth(54));
            make.height.offset(kScaleWidth(56));
        }];
        
        UILabel *countLabel = [[UILabel alloc] init];
        countLabel.tag = 100000;
        countLabel.font = kGlobelDINABoldFont(16);
        countLabel.textColor = kColor(0x181818);
        countLabel.textAlignment = NSTextAlignmentLeft;
        [_diamondView addSubview:countLabel];
        [countLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(10));
            make.top.offset(kScaleWidth(8));
            make.right.offset(-kScaleWidth(2));
        }];
        
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.text = @"购买钻石";
        titleLabel.font = kGlobelMediumFont(15);
        titleLabel.textColor = kColor(0x7024B3);
        [_diamondView addSubview:titleLabel];
        [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(countLabel);
            make.bottom.offset(-kScaleWidth(8));
            make.height.offset(kScaleWidth(23));
        }];

        UIImageView *backIcon = [[UIImageView alloc] init];
        backIcon.image = [UIImage imageNamed:@"right_new_blue"];
        backIcon.contentMode = UIViewContentModeScaleAspectFit;
        [_diamondView addSubview:backIcon];
        [backIcon mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(titleLabel);
            make.left.equalTo(titleLabel.mas_right).offset(kScaleWidth(4));
            make.width.height.offset(kScaleWidth(12));
        }];
        
        [_diamondView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id _Nonnull sender) {
            [self clickTitle:@"购买钻石"];
        }]];
    }
    return _diamondView;
}

-(QYCLA_GradientView *)cointView{
    if (!_cointView){
        _cointView = [[QYCLA_GradientView alloc] init];
        _cointView.qyParm_gradientType = YZEGradientTypeLeftToRight;
        _cointView.qyParm_gradientColorArrays = @[kColor(0xFFE5CD),kColor(0xFFF9EA)];
        _cointView.layer.cornerRadius = kScaleWidth(12);
        _cointView.layer.masksToBounds = true;
        
        UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"mine_myCoin_bg"]];
        [_cointView addSubview:img];
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.bottom.offset(0);
            make.width.offset(kScaleWidth(54));
            make.height.offset(kScaleWidth(56));
        }];
        
        UILabel *countLabel = [[UILabel alloc] init];
        countLabel.tag = 100000;
        countLabel.font = kGlobelDINABoldFont(16);
        countLabel.textColor = kColor(0x2B273A);
        countLabel.textAlignment = NSTextAlignmentLeft;
        
        [_cointView addSubview:countLabel];
        [countLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(10));
            make.top.offset(kScaleWidth(8));
            make.right.offset(-kScaleWidth(2));
        }];
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.text = @"购买金币";
        titleLabel.font = kGlobelMediumFont(15);
        titleLabel.textColor = kColor(0xFD5011);
        [_cointView addSubview:titleLabel];
        [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(countLabel);
            make.bottom.offset(-kScaleWidth(8));
            make.height.offset(kScaleWidth(23));

        }];

        UIImageView *backIcon = [[UIImageView alloc] init];
        backIcon.image = [UIImage imageNamed:@"right_new_red"];
        backIcon.contentMode = UIViewContentModeScaleAspectFit;
        [_cointView addSubview:backIcon];
        [backIcon mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(titleLabel);
            make.left.equalTo(titleLabel.mas_right).offset(kScaleWidth(4));
            make.width.height.offset(kScaleWidth(12));
        }];
        
        [_cointView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UIButton * _Nonnull sender) {
            [self clickTitle:@"购买金币"];
        }]];
    }
    return _cointView;
}

-(UIImageView *)qyParm_jwImgView{
    if (!_qyParm_jwImgView){
        _qyParm_jwImgView = [[UIImageView alloc] init];
        _qyParm_jwImgView.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _qyParm_jwImgView;
}
-(UIImageView *)sexImg{
    if (!_sexImg){
        _sexImg = [[UIImageView alloc] init];
        _sexImg.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _sexImg;
}

-(UIVisualEffectView *)effectV{
    if (!_effectV) {
        UIBlurEffect *blur = [UIBlurEffect effectWithStyle:UIBlurEffectStyleLight];
        _effectV = [[UIVisualEffectView alloc] initWithEffect:blur];
        _effectV.backgroundColor = [UIColor ls_blackAlpha:0.2];
        _effectV.alpha = 1;
    }
    return _effectV;
}

@end

