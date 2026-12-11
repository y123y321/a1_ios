
#define AVATAR_WIDTH_HEIGHT kScaleWidth(60)
#define RIPPLE_WIDTH_HEIGHT kScaleWidth(94)

#import "QYCLA_XZDispatchRoomHostView.h"
#import "QYCLA_CustomButton.h"

#import "QYCLA_GifFaceTool.h"
#import "QYCLA_SeatRippleView.h"
#import "QYCLA_EditAnnouncementController.h"
#import "QYCLA_AnnouncementAlertView.h"
#import "QYCLA_NavigationController.h"
#import "QYCLA_SeatBaseHoneyView.h"

#import "QYCLA_XZOrderPopView.h"
#import "LEEAlert.h"
#import "QYCLA_XZBossDemandView.h"
#import "QYCLA_VoiceRoomBaseController.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_VoiceRoomRedBagDetailView.h"
#import "QYCLA_XZHeatRankView.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_PatterTopView.h"
#import "PatterRuleViewController.h"
#import "SaleTopView.h"

@interface QYCLA_XZDispatchRoomHostView ()

@property(nonatomic, weak) UIView *hostContentView;

@property (nonatomic, weak) QYCLA_BUserBoxImageView *animatedImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@property(nonatomic, strong) SVGAPlayer *svgpaly;

@property (nonatomic, weak) UILabel *qyParm_countDownLabel;
@property (nonatomic, weak) UILabel *qyParm_hostLabel;

@property (nonatomic, weak) UIButton *qyParm_announcementButton;
@property (nonatomic, weak) UIButton *qyParm_giftButton;


@property(nonatomic, assign) BOOL needBossSeat;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) QYCLA_SeatRippleView *qyParm_rippleView;

@property (nonatomic, assign) CGFloat qyParm_durationTime;

@property (nonatomic, assign) NSInteger qyParm_countDownTime;

@property (nonatomic, assign) NSInteger qyParm_bossCountDownTime;
@property (nonatomic, strong) YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel;

@property (nonatomic, strong) YZEVoiceRoomBaseRoomSeatModel *qyParm_bossSeatModel;

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_magicImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_bossMagicImageView;
@property(nonatomic, strong) SVGAPlayer *bosssvgpaly;

@property (nonatomic, strong) UILabel *qyParm_hostTipLabel;
@property (nonatomic, strong) UILabel *qyParm_bossTipLabel;


@property (nonatomic, strong) UILabel *qyParm_redBagCountLabel;
@property (nonatomic, strong) UILabel *qyParm_redBagTimeLabel;
@property (nonatomic, weak) UIImageView *qyParm_redBagBgImageView;
@property (nonatomic, strong) QYCLA_XZTimeCountdown *qyParm_redTimer;
@property (nonatomic, strong) YZEVoiceRoomBaseRedEnvelopeModel *qyParm_redBagModel;

@property (nonatomic, strong) SDAnimatedImageView *qyParm_pkGiftView;
@property (nonatomic, strong) UILabel *qyParm_numLab;


@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_bossImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_bossanimatedImageView;
@property (nonatomic, weak) UILabel *qyParm_bossCountDownLabel;
@property (nonatomic, weak) UILabel *qyParm_bossHostLabel;

@property (nonatomic, weak) QYCLA_SeatRippleView *qyParm_bossRippleView;

@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_datingHoneyView;

@property (nonatomic, strong) QYCLA_XZOrderPopView *qyParm_orderPopView;

@property (nonatomic, strong) UIButton *qyParm_hotBtn;

@property (nonatomic, strong) UILabel *qyParm_howeNameLabel;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_howeImageView;
@property (nonatomic, weak) UIImageView *qyParm_howeBackImageView;
@property (nonatomic, weak) UIImageView *qyParm_howeNameBackImageView;
@property (nonatomic, weak) UIImageView *qyParm_howeNameSetImageView;

@property (nonatomic, assign) NSInteger qyParm_pkCount;

//拍拍房
@property (nonatomic,strong) QYCLA_PatterTopView *patterView;
//未上榜按钮
@property (nonatomic, strong) UIButton *patterGameBtn;
//拍卖房
@property (nonatomic,strong) SaleTopView *saleView;


@end

@implementation QYCLA_XZDispatchRoomHostView

- (instancetype)init {
    
    if (self = [super init]) {
        _qyParm_pkCount = 0;
        
        [self qyFunc_setUpView];
        [self qyFunc_addObservse];
    }
    return self;
}

- (void)qyFunc_addObservse {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showRipple:) name:qyParm_MCOSeatRippleNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_closeRoom) name:qyParm_MCOCloseRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_countDown) name:qyParm_MCOVoiceRoomTimerNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(setHotAction:) name:qyParm_XZRoomHotChangeNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(PlayMagic:) name:kHMD("PlayMagic") object:nil];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(setRoomNaming:) name:qyParm_MCORoomNamingNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(showPk:) name:kHMD("room_pk_invite") object:nil];

    
    kAdd_Observer(kHMD("PK-TypeAction"), self, ProgressChange:, nil);

    MJWeakSelf;
    [self.qyParm_magicImageView addObserverBlockForKeyPath:kHMD("currentAnimatedImageIndex") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        if ([newVal integerValue] == weakSelf.qyParm_magicImageView.animationImages.count) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            weakSelf.qyParm_magicImageView.image = [UIImage new];
            weakSelf.qyParm_magicImageView.hidden = true;
                });
        }
    }];
    
    
    [self.qyParm_bossMagicImageView addObserverBlockForKeyPath:kHMD("currentAnimatedImageIndex") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        if ([newVal integerValue] == weakSelf.qyParm_bossMagicImageView.animationImages.count) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.qyParm_bossMagicImageView.image = [UIImage new];
                weakSelf.qyParm_bossMagicImageView.hidden = true;
            });
        }
    }];
}


- (void)qyFunc_setUpView {
    
    UIView *contview = [UIView new];
    [self addSubview:contview];
    self.hostContentView = contview;
    
    QYCLA_SeatRippleView *qyParm_rippleView = [[QYCLA_SeatRippleView alloc] initWithFrame:CGRectMake(0, 0, RIPPLE_WIDTH_HEIGHT, RIPPLE_WIDTH_HEIGHT)];
    qyParm_rippleView.hidden = YES;
    [contview addSubview:qyParm_rippleView];
    self.qyParm_rippleView = qyParm_rippleView;
    
    QYCLA_BUserImageView *qyParm_hostImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_hostImageView.userInteractionEnabled = YES;
    qyParm_hostImageView.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_hostImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapHost)]];
    [contview addSubview:qyParm_hostImageView];
    self.qyParm_hostImageView = qyParm_hostImageView;
    
    UILabel *qyParm_countDownLabel = [UILabel newLabByColor:kColor(0xffffff) font:kGlobelRegularFont(10)];
    qyParm_countDownLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countDownLabel.backgroundColor = kRGBColor(0x000000, 0.2);
    [qyParm_hostImageView addSubview:qyParm_countDownLabel];
    self.qyParm_countDownLabel = qyParm_countDownLabel;
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.userInteractionEnabled = NO;
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [contview addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
    
    SVGAPlayer *svgapl = [SVGAPlayer new];
    [contview addSubview:svgapl];
    self.svgpaly = svgapl;
    svgapl.userInteractionEnabled = false;
    svgapl.contentMode = UIViewContentModeScaleAspectFit;
    svgapl.whc_SizeEqualView(qyParm_decorationImageView).whc_CenterToView(CGPointZero, qyParm_decorationImageView);

    
    
    QYCLA_BUserBoxImageView *animatedImageView = [[QYCLA_BUserBoxImageView alloc] init];
    [contview addSubview:animatedImageView];
    self.animatedImageView = animatedImageView;
    
    
    UILabel *qyParm_hostLabel = [UILabel newLabByColor:kColor(0xffffff) font:kGlobelRegularFont(10)];
    qyParm_hostLabel.text = @"等待上麦";
    qyParm_hostLabel.textAlignment = NSTextAlignmentCenter;
    [contview addSubview:qyParm_hostLabel];
    self.qyParm_hostLabel = qyParm_hostLabel;
    
    
    QYCLA_SeatRippleView *bossrippleView = [[QYCLA_SeatRippleView alloc] initWithFrame:CGRectMake(0, 0, RIPPLE_WIDTH_HEIGHT, RIPPLE_WIDTH_HEIGHT)];
    bossrippleView.hidden = YES;
    [contview addSubview:bossrippleView];
    self.qyParm_bossRippleView = bossrippleView;
    
    QYCLA_BUserImageView *bosshostImageView = [[QYCLA_BUserImageView alloc] init];
    bosshostImageView.contentMode = UIViewContentModeScaleAspectFill;

    bosshostImageView.userInteractionEnabled = YES;
    bosshostImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("icon_boss")];

    [bosshostImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_bossTap)]];
    [contview addSubview:bosshostImageView];
    self.qyParm_bossImageView = bosshostImageView;
    
    UILabel *bosscountDownLabel = [[UILabel alloc] init];
    bosscountDownLabel.textAlignment = NSTextAlignmentCenter;
    bosscountDownLabel.backgroundColor = kRGBColor(0x000000, 0.2);
    bosscountDownLabel.font = kGlobelRegularFont(10);
    bosscountDownLabel.textColor = kColor(0xffffff);
    [bosshostImageView addSubview:bosscountDownLabel];
    self.qyParm_bossCountDownLabel = bosscountDownLabel;
    
    QYCLA_BUserBoxImageView *qyParm_bossdecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_bossdecorationImageView.userInteractionEnabled = NO;
    qyParm_bossdecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [contview addSubview:qyParm_bossdecorationImageView];
    self.qyParm_bossdecorationImageView = qyParm_bossdecorationImageView;
    
    
    SVGAPlayer *svgapl2 = [SVGAPlayer new];
    [contview addSubview:svgapl2];
    self.bosssvgpaly = svgapl2;
    svgapl2.userInteractionEnabled = false;
    svgapl2.contentMode = UIViewContentModeScaleAspectFit;
    svgapl2.whc_SizeEqualView(qyParm_bossdecorationImageView).whc_CenterToView(CGPointZero, qyParm_bossdecorationImageView);

    
    QYCLA_BUserBoxImageView *qyParm_bossanimatedImageView = [[QYCLA_BUserBoxImageView alloc] init];
    [contview addSubview:qyParm_bossanimatedImageView];
    self.qyParm_bossanimatedImageView = qyParm_bossanimatedImageView;
    
    QYCLA_BUserBoxImageView *qyParm_magicImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_magicImageView.hidden = YES;
    [contview addSubview:qyParm_magicImageView];
    self.qyParm_magicImageView = qyParm_magicImageView;
    
    QYCLA_BUserBoxImageView *boossMagicImageView = [[QYCLA_BUserBoxImageView alloc] init];
    boossMagicImageView.hidden = YES;
    [contview addSubview:boossMagicImageView];
    self.qyParm_bossMagicImageView = boossMagicImageView;
    
    _qyParm_pkGiftView = [[SDAnimatedImageView alloc] init];
    _qyParm_pkGiftView.userInteractionEnabled = true;
    [_qyParm_pkGiftView setImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];

    _qyParm_pkGiftView.hidden = true;
    [contview addSubview:_qyParm_pkGiftView];
    
    [_qyParm_pkGiftView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(24), kScaleWidth(24)));
        make.centerX.equalTo(qyParm_hostImageView);
        make.top.equalTo(qyParm_hostImageView.mas_top).offset(-kScaleWidth(12));
    }];
    
    MJWeakSelf;
    [_qyParm_pkGiftView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:kHMD("xz_/openPKAction") withUserInfo:@{kHMD("index"):@"1"} completion:nil];
        weakSelf.qyParm_pkGiftView.hidden = true;
        weakSelf.qyParm_numLab.hidden = true;
        weakSelf.qyParm_pkCount = 0;
    }]];
    
    self.qyParm_numLab = [UILabel newLabByColor:[UIColor whiteColor] font:kGlobelRegularFont(8)];
    self.qyParm_numLab.text = @"1";

    self.qyParm_numLab.hidden = true;
    self.qyParm_numLab.backgroundColor = [UIColor redColor];
    self.qyParm_numLab.textAlignment = NSTextAlignmentCenter;
    [contview addSubview:self.qyParm_numLab];
    
    [self.qyParm_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(10), kScaleWidth(10)));
        make.left.equalTo(_qyParm_pkGiftView.mas_right);
        make.top.equalTo(qyParm_hostImageView.mas_top).offset(-kScaleWidth(12));
    }];
    kCornerViewBorderRadius(self.qyParm_numLab, kScaleWidth(5), 0, [UIColor clearColor]);
        
    UILabel *bosshostLabel = [UILabel newLabByColor:kColor(0xF6D511) font:kGlobelRegularFont(10)];
    bosshostLabel.text = @"等待上麦";
    bosshostLabel.textAlignment = NSTextAlignmentCenter;
    [contview addSubview:bosshostLabel];
    self.qyParm_bossHostLabel = bosshostLabel;
    
    
    self.qyParm_hostTipLabel = [UILabel newLabByColor:[UIColor whiteColor] font:kGlobelRegularFont(10)];
    self.qyParm_hostTipLabel.backgroundColor = kThemeOldColor;
    self.qyParm_hostTipLabel.text = @"主持";
    self.qyParm_hostTipLabel.textAlignment = NSTextAlignmentCenter;
    [contview addSubview:self.qyParm_hostTipLabel];
    
    self.qyParm_bossTipLabel = [UILabel newLabByColor:[UIColor whiteColor] font:kGlobelRegularFont(10)];
    self.qyParm_bossTipLabel.backgroundColor = kColor(0xFFB440);
    self.qyParm_bossTipLabel.text = @"老板";
    self.qyParm_bossTipLabel.textAlignment = NSTextAlignmentCenter;
    [contview addSubview:self.qyParm_bossTipLabel];
    
    
    QYCLA_SeatBaseHoneyView *qyParm_datingHoneyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    qyParm_datingHoneyView.qyParm_honeyImageView.backgroundColor = [UIColor clearColor];
    qyParm_datingHoneyView.backgroundColor = kRGBColor(0x000000, 0.4);
    [contview addSubview:qyParm_datingHoneyView];
    self.qyParm_datingHoneyView = qyParm_datingHoneyView;
    qyParm_datingHoneyView.whc_TopSpaceEqualView(qyParm_hostImageView).whc_RightSpaceEqualViewOffset(qyParm_hostImageView, -kScaleWidth(9));

 
    
    #pragma mark - 顶部按钮
    UIStackView *stackView = [[UIStackView alloc] init];
    stackView.axis = UILayoutConstraintAxisHorizontal;
    stackView.spacing = kScaleWidth(8);
    
    [self addSubview:stackView];
    [stackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(0);
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
        make.height.offset(kScaleWidth(18));
    }];
    
    UIButton *qyParm_announcementButton = [self backHeadBtn:@"公告"];
    [qyParm_announcementButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_notice")] forState:(UIControlStateNormal)];
    [qyParm_announcementButton addTarget:self action:@selector(qyFunc_editAnnouncement) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_announcementButton = qyParm_announcementButton;
    
    
    UIButton *qyParm_giftButton = [self backHeadBtn:@"礼物记录"];
    [qyParm_giftButton setImage:kIMAGEMake(kHMD("icon_gift")) forState:UIControlStateNormal];
    self.qyParm_giftButton = qyParm_giftButton;
    [qyParm_giftButton addTarget:self action:@selector(qyFunc_clickGift) forControlEvents:UIControlEventTouchUpInside];

    
    self.qyParm_musicBtn = [self backHeadBtn:@"音乐"];
    self.qyParm_musicBtn.hidden = YES;
    [self.qyParm_musicBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_music")] forState:(UIControlStateNormal)];
    [self.qyParm_musicBtn addTarget:self action:@selector(musicAction) forControlEvents:(UIControlEventTouchUpInside)];
    
    self.qyParm_guardBtn = [self backHeadBtn:@"守护"];
    self.qyParm_guardBtn.hidden = YES;
    [self.qyParm_guardBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_guard")] forState:(UIControlStateNormal)];
    [self.qyParm_guardBtn addTarget:self action:@selector(seeGuard) forControlEvents:(UIControlEventTouchUpInside)];

    
    UIButton *qyParm_hotBtn = [self backHeadBtn:@"未上榜"];
    qyParm_hotBtn.titleLabel.lineBreakMode = NSLineBreakByClipping;
    [qyParm_hotBtn setImage:[UIImage imageNamed:kHMD("icon_help")] forState:(UIControlStateNormal)];
    [qyParm_hotBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        QYCLA_XZHeatRankView *view = [[QYCLA_XZHeatRankView alloc] init];
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        [view presentInView:nil];
    }];
    qyParm_hotBtn.alpha = 1;
    self.qyParm_hotBtn = qyParm_hotBtn;
    
    
    // 弹性占位符
     UIView *flexibleSpace = [[UIView alloc] init];
     [flexibleSpace setContentHuggingPriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];
    
    [stackView addArrangedSubview:self.qyParm_hotBtn];
    [stackView addArrangedSubview:qyParm_announcementButton];
    [stackView addArrangedSubview:self.qyParm_musicBtn];
    [stackView addArrangedSubview:flexibleSpace];
    [stackView addArrangedSubview:self.qyParm_guardBtn];
    [stackView addArrangedSubview:self.patterGameBtn];
    [stackView addArrangedSubview:qyParm_giftButton];
    
    
    #pragma mark - 红包
    
    UIImageView *redBImageView = [UIImageView qyFunc_markImageByName:kHMD("room_host_show_redBag")];
    redBImageView.userInteractionEnabled = YES;

    [redBImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_redBagTap)]];
    [self addSubview:redBImageView];
    self.qyParm_redBagBgImageView = redBImageView;
    redBImageView.whc_CenterYToView(0, qyParm_hostImageView).whc_LeftSpace(kScaleWidth(19)).whc_Size(kScaleWidth(22), kScaleWidth(29));
    redBImageView.hidden = true;
    
    UILabel *qyParm_timeLab = [UILabel newLabByColor:[UIColor whiteColor] font:kGlobelMediumFont(10)];
    qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLab.hidden = true;
    [self addSubview:qyParm_timeLab];
    self.qyParm_redBagTimeLabel = qyParm_timeLab;
    qyParm_timeLab.whc_TopSpaceToView(3, redBImageView).whc_CenterXToView(0, redBImageView);
    
    UILabel *qyParm_countLab = [UILabel newLabByColor:kRed2Color font:[UIFont fontWithName:@"Helvetica" size:8]];
    qyParm_countLab.backgroundColor = [UIColor whiteColor];
    qyParm_countLab.textAlignment = NSTextAlignmentCenter;
    qyParm_countLab.hidden = true;
    [self addSubview:qyParm_countLab];
    self.qyParm_redBagCountLabel = qyParm_countLab;
    qyParm_countLab.whc_RightSpaceEqualViewOffset(redBImageView, -kScaleWidth(5)).whc_TopSpaceEqualViewOffset(redBImageView, -kScaleWidth(5)).whc_Height(kScaleWidth(10)).whc_WidthAuto().whc_Width(kScaleWidth(10)).whc_GreaterOrEqual();
    qyParm_countLab.layer.masksToBounds = true;
    qyParm_countLab.layer.cornerRadius = kScaleWidth(5);
    
    
    #pragma mark - 冠名
    QYCLA_BUserImageView *howeImg = [QYCLA_BUserImageView new];
    howeImg.contentMode = UIViewContentModeScaleAspectFill;

    [howeImg setImage:kIMAGEMake(kHMD("icon_richman"))];
    [contview addSubview:howeImg];
    self.qyParm_howeImageView = howeImg;
    
    UIImageView *qyParm_howeImageView = [UIImageView qyFunc_markImageByName:kHMD("icon_richman_2")];
    qyParm_howeImageView.contentMode = UIViewContentModeScaleAspectFill;

    qyParm_howeImageView.userInteractionEnabled = YES;
    [qyParm_howeImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(howe_Tap)]];

    [contview addSubview:qyParm_howeImageView];
    self.qyParm_howeBackImageView = qyParm_howeImageView;
    UIImageView *howeImageView2 = [UIImageView qyFunc_markImageByName:kHMD("rich_icon_shenhao")];
    howeImageView2.contentMode = UIViewContentModeScaleAspectFill;

    [contview addSubview:howeImageView2];
    self.qyParm_howeNameBackImageView = howeImageView2;


    UIImageView *howeImageView3 = [UIImageView qyFunc_markImageByName:kHMD("rich_icon_switch")];
    howeImageView3.contentMode = UIViewContentModeScaleAspectFill;

    [contview addSubview:howeImageView3];
    self.qyParm_howeNameSetImageView = howeImageView3;

    
    self.qyParm_howeNameLabel = [UILabel newLabByColor:[UIColor whiteColor] font:kGlobelRegularFont(8)];
    self.qyParm_howeNameLabel.text = @"暂无冠名";
    self.qyParm_howeNameLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_howeNameLabel.lineBreakMode = NSLineBreakByTruncatingMiddle;
    [contview addSubview:self.qyParm_howeNameLabel];


    
 
    
}

- (UIButton *)backHeadBtn :(NSString *)str {
    UIButton *btn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(10) title:kstrForMat(@" ", str)];
    [btn setBackgroundColor:kRGBColor(0x000000, 0.2)];
    btn.layer.cornerRadius = kScaleWidth(10);
    [btn setContentEdgeInsets:UIEdgeInsetsMake(0, 6, 0, 6)];
    btn.titleLabel.lineBreakMode = NSLineBreakByClipping;
    btn.layer.masksToBounds = true;
    return btn;
}

- (void)senderAction {
    
}

- (void)qyFunc_dSettopHeadView:(NSString *)week_rank_top_avatar{
    return;
}


- (void)qyFunc_redBagTap {
    QYCLA_VoiceRoomRedBagDetailView *cardView = [[QYCLA_VoiceRoomRedBagDetailView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 390)];
    MJWeakSelf
    [cardView setTimeModel:self.qyParm_redBagModel withBlock:^(YZEVoiceRoomBaseRedEnvelopeDetailModel * _Nullable model) {
        if (!model.t_id.isNotBlank) {
            weakSelf.qyParm_redBagTimeLabel.hidden = true;
            weakSelf.qyParm_redBagCountLabel.hidden = true;
            weakSelf.qyParm_redBagBgImageView.hidden = true;
        }
        YZEVoiceRoomBaseRedEnvelopeModel *newmodel = [YZEVoiceRoomBaseRedEnvelopeModel new];
        newmodel.dataCount = model.dataCount;
        newmodel.data = model;
        [weakSelf qyFunc_dSetredBagModel:newmodel];
    }];
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeMaxWidth(cardView.qyParm_bgImgView.width)
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = cardView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeClickBackgroundClose(YES)
    .LeeCloseComplete(^{
        [cardView qyFunc_dellocView];
    })
    .LeeShow();
}

- (void)qyFunc_dSetredBagModel:(YZEVoiceRoomBaseRedEnvelopeModel *)model{
    return;
    self.qyParm_redBagModel = model;
    if (model.dataCount > 0) {
        
        self.qyParm_redBagBgImageView.hidden = false;
        self.qyParm_redBagCountLabel.hidden = false;
        self.qyParm_redBagTimeLabel.hidden = true;
        
        
        self.qyParm_redBagCountLabel.text = @(model.dataCount).stringValue;
        if (model.data.duraiont_time.intValue > 0) {
            self.qyParm_redBagTimeLabel.hidden = false;
            MJWeakSelf
            [self.qyParm_redTimer StarTime:model.data.duraiont_time.intValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
                if ([time isEqualToString:@"0"]) {
                    weakSelf.qyParm_redBagTimeLabel.hidden = true;
                    [weakSelf qyFunc_deallocView];
                }
                weakSelf.qyParm_redBagModel.data.duraiont_time = @(weakSelf.qyParm_redBagModel.data.duraiont_time.intValue-1).stringValue;
                [weakSelf.qyParm_redBagTimeLabel setText:time];
            } type:(XZTimeCountdownTimeTypeMM_SS)];
        }
    }
}

- (void)qyFunc_commingRedBagModel:(YZEVoiceRoomBaseRedEnvelopeDetailModel *)model{
    if (self.qyParm_redBagModel.dataCount == 0) {
        self.qyParm_redBagModel.data = model;
    }
    self.qyParm_redBagModel.dataCount += 1;
    [self qyFunc_dSetredBagModel:self.qyParm_redBagModel];
}

- (void)musicAction {
    [QYCLA_MGJRouter openURL:kHMD("YZERoomPushPlayMusicView")];
}

- (void)seeGuard {
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewGuardRankRouter];
}

- (void)qyFunc_showRipple:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *seat_number = [data valueForKey:@"seat_number"];
    NSInteger number = [seat_number integerValue];
    if (number != 0 && number != 9) {
        return ;
    }
    if (number == 9) {
        self.qyParm_bossRippleView.qyParm_effectsUrl = [data valueForKey:kHMD("user_sound_wave_source")];
        [self.qyParm_bossRippleView qyFunc_showRipple];
    } else {
        self.qyParm_rippleView.qyParm_effectsUrl = [data valueForKey:kHMD("user_sound_wave_source")];
        [self.qyParm_rippleView qyFunc_showRipple];
    }
}

- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    
    
    if (qyParm_seatModel.is_last_month_super_user.isNotBlank && [qyParm_seatModel.is_last_month_super_user isEqualToString:@"Y"]) {
        self.qyParm_hostLabel.textColor = kColor(0xFFFF47);
    }else{
        self.qyParm_hostLabel.textColor = kColor(0xffffff);
    }

    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        self.qyParm_hostLabel.text = qyParm_seatModel.user_nickname;
        [self.qyParm_hostImageView qyFunc_setImageUserWithUrl:qyParm_seatModel.user_avatar];

        self.animatedImageView.hidden = !qyParm_seatModel.isShowingEmoticon;
        self.qyParm_rippleView.hidden = NO;
        self.qyParm_hostTipLabel.hidden = true;
        [self showDecoration:qyParm_seatModel :self.qyParm_decorationImageView :self.svgpaly];
    } else {
        self.qyParm_hostTipLabel.hidden = false;
        self.qyParm_hostLabel.text = @"等待上麦";
        self.qyParm_hostImageView.image = [UIImage imageNamed:kHMD("icon_host")];

        self.animatedImageView.hidden = YES;
        self.qyParm_rippleView.hidden = YES;
        [self qyFunc_closeRoom];
        self.qyParm_decorationImageView.hidden = self.svgpaly.hidden = YES;
    }
    
    
    self.qyParm_countDownTime = qyParm_seatModel.room_seat_count_down_duration;
    
    if (qyParm_seatModel.room_seat_count_down_duration > 0) {
        self.qyParm_countDownLabel.hidden = NO;
        self.qyParm_countDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_countDownTime];
    } else {
        self.qyParm_countDownLabel.hidden = YES;;
    }
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
        self.qyParm_datingHoneyView.hidden = NO;
        [self.qyParm_datingHoneyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
        
        [self.qyParm_datingHoneyView qyFunc_setViewColorWithGender:qyParm_seatModel.gender_type];
        
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        self.qyParm_datingHoneyView.hidden = YES;
    } else {
        self.qyParm_datingHoneyView.hidden = ![self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"Y"];
        [self.qyParm_datingHoneyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
    }
}

- (void)qyFunc_updateSeatBossUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && [qyParm_seatModel.room_seat_number isEqualToString:@"9"] && qyParm_seatModel.user_id.isNotBlank) {

        self.qyParm_bossHostLabel.text = qyParm_seatModel.user_nickname;
        [self.qyParm_bossImageView qyFunc_setImageUserWithUrl:qyParm_seatModel.user_avatar];
        self.qyParm_bossHostLabel.text = qyParm_seatModel.user_nickname;
        self.qyParm_bossanimatedImageView.hidden = !qyParm_seatModel.isShowingEmoticon;
        self.qyParm_bossRippleView.hidden = NO;
        self.qyParm_bossTipLabel.hidden = true;
        
        [self showDecoration:qyParm_seatModel :self.qyParm_bossdecorationImageView :self.bosssvgpaly];

    } else {
        self.qyParm_bossdecorationImageView.hidden = self.bosssvgpaly.hidden = YES;
        self.qyParm_bossImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("icon_boss")];
        self.qyParm_bossHostLabel.text = @"等待上麦";
        self.qyParm_bossanimatedImageView.hidden = YES;
        self.qyParm_bossRippleView.hidden = YES;
        self.qyParm_bossTipLabel.hidden = false;
        if (self.qyParm_bossImageView.hidden) {
            self.qyParm_bossTipLabel.hidden = true;
        }
        [self qyFunc_closeRoom];
    }
    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
        self.qyParm_bossImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal_lock_boss")];
    }
    
    self.qyParm_bossCountDownTime = qyParm_seatModel.room_seat_count_down_duration;
    if (qyParm_seatModel.room_seat_count_down_duration > 0) {
        self.qyParm_bossCountDownLabel.hidden = NO;
        self.qyParm_bossCountDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_bossCountDownTime];
    } else {
        self.qyParm_bossCountDownLabel.hidden = YES;;
    }
}


- (void)showDecoration:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel :(QYCLA_BUserBoxImageView *)imageView :(SVGAPlayer *)player{
    
    if (qyParm_seatModel.user_avatar_frame_svga.isNotBlank) {
        imageView.hidden = true;
        player.hidden = false;
        MJWeakSelf
        [KKPSVG parseUrl:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, qyParm_seatModel.user_avatar_frame_svga) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            player.videoItem = videoItem;
            [player startAnimation];
        } failureBlock:^(NSError * _Nullable error) {
            player.hidden = true;
            imageView.hidden = !qyParm_seatModel.user_frame_source.isNotBlank;
            [imageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
        }];
    }else{
        player.hidden = true;
        imageView.hidden = !qyParm_seatModel.user_frame_source.isNotBlank;
        [imageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
    }
}



- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift {
    if (seatNumber.intValue == 0 && ![self.qyParm_seatModel.user_id isEqualToString:@"0"]) {
        self.animatedImageView.image = [[QYCLA_GifFaceTool shareInstance] qyFunc_getGifFaceImageWithEmoticon_id:emoticon_id emoticon_name:emoticon_name emoticon_gift:emoticon_gift];
        self.qyParm_seatModel.isShowingEmoticon = YES;
        self.animatedImageView.hidden = NO;
    } else {
        self.qyParm_bossanimatedImageView.image = [[QYCLA_GifFaceTool shareInstance] qyFunc_getGifFaceImageWithEmoticon_id:emoticon_id emoticon_name:emoticon_name emoticon_gift:emoticon_gift];
        self.qyParm_bossanimatedImageView.hidden = NO;
        self.qyParm_bossSeatModel.isShowingEmoticon = YES;
    }
    self.qyParm_durationTime = 3.0;
}


- (void)qyFunc_closeRoom {
    self.qyParm_seatModel.isShowingEmoticon = NO;
    self.qyParm_bossSeatModel.isShowingEmoticon = NO;
    [self.animatedImageView stopAnimating];
    [self.qyParm_bossanimatedImageView stopAnimating];
    self.animatedImageView.hidden = YES;
    self.qyParm_bossanimatedImageView.hidden = YES;
}


- (CGRect)qyFunc_getHostSeatFrame {
    CGRect frm = [self convertRect:self.qyParm_decorationImageView.frame toView:self.superview];
    frm.origin.y += self.hostContentView.mj_y;
    return frm;
}
- (CGRect)qyFunc_getBossSeatFrame {
    CGRect frm = [self convertRect:self.qyParm_bossImageView.frame toView:self.superview];
    frm.origin.y += self.hostContentView.mj_y;
    return frm;
}

//冠名
- (void)refreshNaming {
   
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
        self.qyParm_howeImageView.hidden = true;
        self.qyParm_howeNameLabel.hidden = true;
        self.qyParm_howeNameSetImageView.hidden = true;
        
        self.qyParm_howeBackImageView.hidden = true;
        self.qyParm_howeNameBackImageView.hidden = true;
        
    }else{
        
        self.qyParm_howeBackImageView.hidden = false;
        self.qyParm_howeNameBackImageView.hidden = false;
        
        if (self.qyParm_baseModel.roleType == YZEUserRoleNormal) {
            self.qyParm_howeNameSetImageView.hidden = true;
        }else{
            self.qyParm_howeNameSetImageView.hidden = false;
        }
        if (self.qyParm_baseModel.naming_user.user_id.isNotBlank &&![self.qyParm_baseModel.naming_user.user_id isEqualToString:@"0"]) {
            [self.qyParm_howeImageView qyFunc_setImageWithUrl:self.qyParm_baseModel.naming_user.user_avatar placeholder:[UIImage imageNamed:@"screen_one_icon"]];
            [self.qyParm_howeNameLabel setText:[NSString stringWithFormat:@" %@冠名 ",self.qyParm_baseModel.naming_user.user_nickname]];
        }else{
            self.qyParm_howeImageView.image = kIMAGEMake(kHMD("icon_richman"));
            self.qyParm_howeNameLabel.text = @"暂无冠名";
        }
    }
    
}

- (void)qyFunc_changeGameDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    self.qyParm_baseModel.room_play_game = qyParm_baseModel.room_play_game;
    self.qyParm_baseModel.isInGame = qyParm_baseModel.isInGame;

    if (self.qyParm_baseModel.isInGame) {
        self.hostContentView.hidden = true;
        return;;
    }
    self.hostContentView.hidden = false;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    /// 顶部按钮
    if (![qyParm_hostModel.user_id isEqualToString:@"0"] && qyParm_hostModel.user_id.isNotBlank) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
            self.qyParm_guardBtn.hidden = NO;
        } else {
            self.qyParm_guardBtn.hidden = YES;
        }
    } else {
        self.qyParm_guardBtn.hidden = YES;
    }
    if ([qyParm_baseModel.room_party_flg isEqualToString:@"N"]) {
        self.qyParm_hotBtn.hidden = true;
        [self.patterGameBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_hotBtn);
            make.right.equalTo(self).offset(-kScaleWidth(12));
        }];
    } else {
        self.qyParm_hotBtn.hidden = false;
        [self.patterGameBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_hotBtn);
            make.right.equalTo(self.qyParm_hotBtn.mas_left).offset(-kScaleWidth(12));
        }];
    }
    NSString *string = self.qyParm_baseModel.room_hot_info.hot_value;
    if (self.qyParm_baseModel.room_hot_info.hot_value.intValue > 10000) {
        float qyParm_num = (float)self.qyParm_baseModel.room_hot_info.hot_value.floatValue/10000;
        string = [NSString stringWithFormat:@"%.2f万",qyParm_num];
    }
    [self.qyParm_hotBtn setTitle:[NSString stringWithFormat:@" %@ %@",self.qyParm_baseModel.room_hot_info.rank_index,string] forState:(UIControlStateNormal)];
    [self.qyParm_hotBtn layoutSubviews];
    
    [self hiddeNoticeAlert];

    [self qyFunc_changeGameDataWithModel:qyParm_baseModel];
    
    self.needBossSeat = [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagCircle] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding];
    if (!self.needBossSeat) {
        self.qyParm_bossHostLabel.hidden = true;
    } else {
        self.qyParm_bossHostLabel.text = @"等待上麦";
        self.qyParm_bossSeatModel = qyParm_baseModel.room_seat.lastObject;
    }
    
    [self refreshNaming];
    
    self.qyParm_seatModel = qyParm_baseModel.room_seat.firstObject;
   
    [self qyFunc_updateSeatBossUserInfoWithSeatModel:self.qyParm_bossSeatModel];
    [self qyFunc_updateSeatUserInfoWithSeatModel:self.qyParm_seatModel];
    
    
    self.qyParm_countDownTime = self.qyParm_seatModel.room_seat_count_down_duration;
    self.qyParm_bossCountDownTime = self.qyParm_bossSeatModel.room_seat_count_down_duration;
    [self.qyParm_datingHoneyView qyFunc_setHoney:self.qyParm_seatModel.room_seat_heart_value];
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
        self.qyParm_datingHoneyView.hidden = NO;
        [self.qyParm_datingHoneyView qyFunc_setViewColorWithGender:self.qyParm_seatModel.gender_type];
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        self.qyParm_datingHoneyView.hidden = YES;
    } else {
        self.qyParm_datingHoneyView.hidden = ![self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"Y"];
    }
    
    
    //拍拍厅
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]){
        self.patterView.hidden = NO;
        [self.patterView qyFunc_setViewDataWithModel:qyParm_baseModel];
        self.patterGameBtn.hidden = NO;
    }else{
        self.patterView.hidden = YES;
        self.patterGameBtn.hidden = YES;
    }
    
    //拍卖厅
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
        self.saleView.hidden = NO;
        [self.saleView qyFunc_setViewDataWithModel:qyParm_baseModel];
        self.patterGameBtn.hidden = NO;
    }else{
        self.saleView.hidden = YES;
        self.patterGameBtn.hidden = YES;
    }
    
    
    self.qyParm_bossImageView.hidden = !self.needBossSeat;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)hiddeNoticeAlert {
    NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
    NSDate *now = [NSDate date];
    NSDate *agoDate = [userDefault objectForKey:self.qyParm_baseModel.room_id];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"yyyy-MM-dd"];
    NSString *ageDateString = [dateFormatter stringFromDate:agoDate];
    NSString *nowDateString = [dateFormatter stringFromDate:now];
    BOOL qyParm_do_not_need_newbie_guide = [userDefault boolForKey:kHMD("qyParm_D_NOT_ND_NE_GE")];
    
    if (![ageDateString isEqualToString:nowDateString] && qyParm_do_not_need_newbie_guide) {
        NSDate *nowDate = [NSDate date];
        NSUserDefaults *dataUser = [NSUserDefaults standardUserDefaults];
        [dataUser setObject:nowDate forKey:self.qyParm_baseModel.room_id];
        [dataUser synchronize];
        
        if (self.qyParm_baseModel.roleType == YZEUserRoleNormal) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [QYCLA_MGJRouter openURL:kHMD("Cannle")];
            });
        }
    }
}

- (void)qyFunc_countDown {
    
    
    
    if (self.qyParm_countDownTime > 0) {
        self.qyParm_countDownTime--;
        self.qyParm_countDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_countDownTime];
        self.qyParm_seatModel.room_seat_count_down_duration = self.qyParm_countDownTime;
    } else {
        self.qyParm_countDownLabel.hidden = YES;
    }
    
    if (self.qyParm_bossCountDownTime > 0) {
        self.qyParm_bossCountDownTime--;
        self.qyParm_bossCountDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_bossCountDownTime];
        self.qyParm_bossSeatModel.room_seat_count_down_duration = self.qyParm_bossCountDownTime;
    } else {
        self.qyParm_bossCountDownLabel.hidden = YES;
    }
    
    if (self.qyParm_durationTime > 0) {
        self.qyParm_durationTime --;
    } else {
        [self qyFunc_closeRoom];
    }
}

- (void)PlayMagic:(NSNotification *)noti {
    NSDictionary *data = [noti.object objectForKey:@"data"];


    
    NSArray *qyParm_user_list = [data objectForKey:@"user_list"];


    NSString *gift_magical_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_magical_source"]];
    
    NSArray *user_listModels = [NSArray yy_modelArrayWithClass:[YZEVoiceRoomBaseRoomSeatModel class] json:qyParm_user_list.yy_modelToJSONString];
    
    if (user_listModels.count > 0) {
        [user_listModels enumerateObjectsUsingBlock:^(YZEVoiceRoomBaseRoomSeatModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (obj.room_seat_number.intValue == 0 || obj.room_seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
                if (obj.room_seat_number.intValue == 0) {
                    self.qyParm_magicImageView.hidden = false;
                    [self.qyParm_magicImageView qyFunc_setImageWithUrl:gift_magical_source];
                } else {
                    self.qyParm_bossMagicImageView.hidden = false;
                    [self.qyParm_magicImageView qyFunc_setImageWithUrl:gift_magical_source];
                }
                *stop = true;
                return;
            }
        }];
    }
}


- (void)qyFunc_tapHost {
    
    if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        if ([self.qyParm_seatModel.user_id isEqualToString:@"0"]) {
            if (self.qyParm_baseModel.is_onSeat == YES) {
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否要上主持位？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToNormalSwitchToHostSeatWithHostView)]) {
                        [self.delegate qyFunc_didTouchToNormalSwitchToHostSeatWithHostView];
                    }
                }];
            } else {
                if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToEnterHostSeatWithHostView)]) {
                    [self.delegate qyFunc_didTouchToEnterHostSeatWithHostView];
                }
            }
        } else {
            
//            //拍拍房心动表白和约会成功不能下麦
//            if ([self.qyParm_baseModel.room_category isEqualToString:@"patted"] && self.qyParm_baseModel.is_onHost){
//                if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
//                    return;
//                }
//            }
            
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = self.qyParm_seatModel.user_id;
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_hostViewDidTouchToViewCardWithParameters:)]) {
                [self.delegate qyFunc_hostViewDidTouchToViewCardWithParameters:parameters];
            }
        }
    } else {
        if (![self.qyParm_seatModel.user_id isEqualToString:@"0"]) {
            
   
            
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = self.qyParm_seatModel.user_id;

            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_hostViewDidTouchToViewCardWithParameters:)]) {
                [self.delegate qyFunc_hostViewDidTouchToViewCardWithParameters:parameters];
            }
        } else {
            
            [Toast showTipsViewWithString:@"普通用户不能上主持位!"];
        }
    }
    
}


- (void)howe_Tap {
    if (self.qyParm_howeNameSetImageView.hidden == true) {
        NSString *userID = self.qyParm_baseModel.naming_user.user_id;
        if (userID.isNotBlank &&![userID isEqualToString:@"0"]) {

            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = userID;

            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToViewCardWithParameters:)]) {
                [self.delegate qyFunc_seatViewDidTouchToViewCardWithParameters:parameters];
            }
        }
    }else{
        [QYCLA_MGJRouter openURL:kHMD("hostTouchNaming")];

    }
}
- (void)qyFunc_bossTap {
    
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_bossSeatModel;
    if (!self.needBossSeat) {
        return;
    }
    if (![qyParm_seatModel.user_id isEqualToString:@"0"]) {

        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
            }
        } else {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = qyParm_seatModel.user_id;

            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToViewCardWithParameters:)]) {
                [self.delegate qyFunc_seatViewDidTouchToViewCardWithParameters:parameters];
            }
        }
        return;
    }
    [self qyFunc_bossTapOrder:false];
}

- (void)qyFunc_bossTapOrder:(BOOL)isOrderTap {
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_bossSeatModel;
    if ([qyParm_hostModel.user_id isEqualToString:@"0"]) {

        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {

            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                }
            } else {
                if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {

                    [Toast showTipsViewWithString:@"该位置不允许上麦"];
                } else {
                    [Toast showTipsViewWithString:@"主持不在哦~"];
                }
            }
        } else {
            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {

                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    }
                }
            } else {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {

                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }else{
                    [Toast showTipsViewWithString:@"位置上有人了 请稍后再试哦"];
                }
            }
        }
    } else {
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {

            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                if (isOrderTap) {
                    self.qyParm_orderPopView.viewType = XZOrderPopViewTypeBoss;
                    [self.qyParm_orderPopView presentInView:nil];
                }else{
                    
                    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]) {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }else{
                        if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                            self.qyParm_orderPopView.viewType = XZOrderPopViewTypeBoss;
                            [self.qyParm_orderPopView presentInView:nil];
                        }
                    }
                  
                }
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:qyParm_seatModel.room_seat_number];
                    }
                }
            }
        } else {////自由麦

            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {

                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:qyParm_seatModel.room_seat_number];
                    }
                }
            } else if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {

                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    }
                }
            }
        }
    }
}

- (void)qyFunc_clickGift {
    [QYCLA_MGJRouter openURL:qyParm_MCORoomCheckRoomGiftRouter];
}

- (void)qyFunc_editAnnouncement {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        
        QYCLA_EditAnnouncementController *editAnnouncement = [[QYCLA_EditAnnouncementController alloc] init];
        editAnnouncement.qyParm_baseModel = self.qyParm_baseModel;
        QYCLA_NavigationController *navi = [QYCLA_NavigationController rootVC:editAnnouncement];
        navi.modalPresentationStyle = UIModalPresentationFullScreen;
        [vc presentViewController:navi animated:YES completion:nil];
    } else {
        
        
        CGRect rect = [self convertRect:self.qyParm_announcementButton.frame toView:vc.view];
        
        QYCLA_AnnouncementAlertView *announcement = [[QYCLA_AnnouncementAlertView alloc] initWithFrame:vc.view.bounds title:self.qyParm_baseModel.room_notice_title content:self.qyParm_baseModel.room_notice_word origin:CGPointMake(self.qyParm_announcementButton.centerX, CGRectGetMaxY(rect) + kScaleWidth(5))];
        [vc.view addSubview:announcement];
    }
}

- (QYCLA_XZOrderPopView *)qyParm_orderPopView {
    if (!_qyParm_orderPopView) {
        _qyParm_orderPopView = [[QYCLA_XZOrderPopView alloc] init];
        
        MJWeakSelf;
        
        _qyParm_orderPopView.qyParm_callBackTrial = ^(XZOrderPopViewType viewType) {
            if (viewType == XZOrderPopViewTypeBoss) {
                if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                    [weakSelf.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:weakSelf.qyParm_bossSeatModel.room_seat_number];
                    
                    [weakSelf.qyParm_orderPopView qyFunc_dismissAnimated:YES completion:nil];
                }
            }
        };
    }
    return _qyParm_orderPopView;
}

- (void)dealloc {
    kLog(@"---%@销毁了", self);
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat hostImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat hostImageViewH = AVATAR_WIDTH_HEIGHT;
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] ){
        hostImageViewW = kScaleWidth(48);
        hostImageViewH = kScaleWidth(48);
    }
    

    CGFloat hostctY = kScaleWidth(10)+kScaleWidth(20);
    self.hostContentView.frame = CGRectMake(0, hostctY, self.width, self.height-hostctY);
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat hostImageViewX = (kWidth - hostImageViewW)/2;
    if (self.needBossSeat) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]) {
            hostImageViewX = kScaleWidth(12);
        }else{
            hostImageViewX = kScaleWidth(42);
        }
    }
    CGFloat hostImageViewY = 0;
    self.qyParm_hostImageView.frame = CGRectMake(hostImageViewX, hostImageViewY, hostImageViewW, hostImageViewH);
    [self.qyParm_hostImageView qyFunc_cornerAllCornersWithCornerRadius:hostImageViewH * 0.5];
    
    self.qyParm_countDownLabel.frame = self.qyParm_hostImageView.bounds;
    [self.qyParm_countDownLabel qyFunc_cornerAllCornersWithCornerRadius:AVATAR_WIDTH_HEIGHT * 0.5];

    CGFloat decorationImageViewW = hostImageViewW * scale;
    CGFloat decorationImageViewH = hostImageViewH * scale;
    CGFloat decorationImageViewX = hostImageViewX + (hostImageViewW - decorationImageViewW) * 0.5;
    CGFloat decorationImageViewY = hostImageViewY + (hostImageViewH - decorationImageViewH) * 0.5;
    self.qyParm_decorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    
    CGFloat hostTipLabelH = kScaleWidth(14);
    CGFloat hostTipLabelW = kScaleWidth(37);
    CGFloat hostTipLabelX = hostImageViewX + (hostImageViewW - hostTipLabelW) * 0.5;;
    CGFloat hostTipLabelY = self.qyParm_hostImageView.bottom - hostTipLabelH;
    self.qyParm_hostTipLabel.frame = CGRectMake(hostTipLabelX, hostTipLabelY, hostTipLabelW, hostTipLabelH);
    [self.qyParm_hostTipLabel qyFunc_cornerAllCornersWithCornerRadius:hostTipLabelH/2];
    
    CGFloat hostLabelH = kScaleWidth(16);
    CGFloat hostLabelW = hostImageViewW * 1.5;
    CGFloat hostLabelX = hostImageViewX-hostImageViewW*0.25;
    CGFloat hostLabelY = self.qyParm_hostTipLabel.bottom + 2;
    self.qyParm_hostLabel.frame = CGRectMake(hostLabelX, hostLabelY, hostLabelW, hostLabelH);
    
    
    CGFloat rippleViewW = RIPPLE_WIDTH_HEIGHT;
    CGFloat rippleViewH = RIPPLE_WIDTH_HEIGHT;
    CGFloat rippleViewX = hostImageViewX + (hostImageViewW - rippleViewW) * 0.5;
    CGFloat rippleViewY = hostImageViewY + (hostImageViewH - rippleViewH) * 0.5;
    self.qyParm_rippleView.frame = CGRectMake(rippleViewX, rippleViewY, rippleViewW, rippleViewH);
    
    CGFloat animatedImageViewW = hostImageViewW * 1.1;
    CGFloat animatedImageViewH = hostImageViewH * 1.1;
    CGFloat animatedImageViewX = hostImageViewX + (hostImageViewW - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = hostImageViewY + (hostImageViewH - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_magicImageView.frame = self.animatedImageView.frame;
    
    CGFloat bossImageViewX = 0.0f;
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]) {
        bossImageViewX = kWidth - hostImageViewW - kScaleWidth(12);
    }else{
        bossImageViewX = kWidth - hostImageViewW - kScaleWidth(42);
    }
    
 
    self.qyParm_bossImageView.frame = CGRectMake(bossImageViewX, self.qyParm_hostImageView.top, hostImageViewW, hostImageViewW);
    
    [self.qyParm_bossImageView qyFunc_cornerAllCornersWithCornerRadius:hostImageViewH * 0.5];
    
    self.qyParm_bossCountDownLabel.frame = self.qyParm_bossImageView.bounds;
    [self.qyParm_bossCountDownLabel qyFunc_cornerAllCornersWithCornerRadius:hostImageViewW * 0.5];
    
    CGFloat bossdecorationImageViewX = bossImageViewX + (hostImageViewW - decorationImageViewW) * 0.5;
    self.qyParm_bossdecorationImageView.frame = CGRectMake(bossdecorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    
    CGFloat bossHostTipLabelX = bossImageViewX + (hostImageViewW - hostTipLabelW) * 0.5;;
    self.qyParm_bossTipLabel.frame = CGRectMake(bossHostTipLabelX, hostTipLabelY, hostTipLabelW, hostTipLabelH);
    [self.qyParm_bossTipLabel qyFunc_cornerAllCornersWithCornerRadius:hostTipLabelH/2];
    
    
    
    CGFloat bossHostLabelW = hostLabelW;
    CGFloat bossHostLabelX = bossImageViewX-hostImageViewW*0.25;
    CGFloat bossHostLabelY = self.qyParm_bossTipLabel.bottom + 2;
    self.qyParm_bossHostLabel.frame = CGRectMake(bossHostLabelX, bossHostLabelY, bossHostLabelW, hostLabelH);
    
    CGFloat bossrippleViewX = bossImageViewX + (hostImageViewW - rippleViewW) * 0.5;
    self.qyParm_bossRippleView.frame = CGRectMake(bossrippleViewX, rippleViewY, rippleViewW, rippleViewH);
    
    CGFloat bossAnimatedImageViewX = bossImageViewX + (hostImageViewW - animatedImageViewW) * 0.5;
    self.qyParm_bossanimatedImageView.frame = CGRectMake(bossAnimatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_bossMagicImageView.frame = self.qyParm_bossanimatedImageView.frame;
    
    CGFloat howeW = kScaleWidth(40);
    CGFloat howeImageViewX = kWidth - howeW - kScaleWidth(60);
    if (self.needBossSeat) {
        howeImageViewX = (kWidth - howeW)/2;
    }
    self.qyParm_howeImageView.frame = CGRectMake(howeImageViewX, self.qyParm_hostImageView.top+kScaleWidth(14), howeW, howeW);
    [self.qyParm_howeBackImageView setSize:CGSizeMake(kScaleWidth(56), kScaleWidth(64))];
    [self.qyParm_howeBackImageView setCenter:self.qyParm_howeImageView.center];
    self.qyParm_howeNameSetImageView.frame = CGRectMake(howeImageViewX + howeW - kScaleWidth(6), self.qyParm_howeImageView.top, kScaleWidth(13), kScaleWidth(13));
    
    CGFloat howenBacw = kScaleWidth(50);
    
    [self.qyParm_howeNameBackImageView setSize:CGSizeMake(howenBacw, kScaleWidth(14))];
    [self.qyParm_howeNameBackImageView setCenter:self.qyParm_howeImageView.center];
    self.qyParm_howeNameBackImageView.mj_y = self.qyParm_howeImageView.bottom - kScaleWidth(6);

    
    self.qyParm_howeNameLabel.frame = self.qyParm_howeNameBackImageView.frame;
    [self.qyParm_howeImageView qyFunc_cornerAllCornersWithCornerRadius:howeW * 0.5];
    
  
}

- (QYCLA_XZTimeCountdown *)qyParm_redTimer{
    if (!_qyParm_redTimer) {
        _qyParm_redTimer = [[QYCLA_XZTimeCountdown alloc]init];
    }
    return _qyParm_redTimer;
}


- (void)qyFunc_deallocView {
    [self.qyParm_redTimer stop];
    self.qyParm_redTimer = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];

}

- (void)setRoomNaming:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    YZERoomNamingModel *model = [YZERoomNamingModel yy_modelWithDictionary:data];
    self.qyParm_baseModel.naming_user = model;
    [self refreshNaming];
}

- (void)setHotAction:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    self.qyParm_baseModel.room_hot_info.hot_value = kstrForMat(@"", [data valueForKey:kHMD("hot_value")]);




    self.qyParm_baseModel.room_hot_info.rank_index = [data valueForKey:kHMD("rank_index")];

    
    
    NSString *string = self.qyParm_baseModel.room_hot_info.hot_value;
    if (self.qyParm_baseModel.room_hot_info.hot_value.intValue > 10000) {
        float qyParm_num = (float)self.qyParm_baseModel.room_hot_info.hot_value.floatValue/10000;
        string = [NSString stringWithFormat:@"%.2f万",qyParm_num];
    }
    
    [self.qyParm_hotBtn setTitle:[NSString stringWithFormat:@" %@ %@",self.qyParm_baseModel.room_hot_info.rank_index,string] forState:(UIControlStateNormal)];
    [self.qyParm_hotBtn layoutSubviews];

}

- (void)showPk:(NSNotification *)info {
    _qyParm_pkCount++;
    self.qyParm_numLab.text = @(_qyParm_pkCount).stringValue;
    self.qyParm_numLab.hidden = false;
    self.qyParm_pkGiftView.hidden = false;
}

- (void)ProgressChange:(NSNotification *)center {
    _qyParm_pkCount=0;
    self.qyParm_numLab.text = @"1";
    self.qyParm_numLab.hidden = true;
    self.qyParm_pkGiftView.hidden = true;
}

-(QYCLA_PatterTopView *)patterView{
    if(!_patterView){
        _patterView = [[NSBundle mainBundle] loadNibNamed:@"QYCLA_PatterTopView" owner:self options:nil].firstObject;
        _patterView.autoresizingMask = UIViewAutoresizingNone;
        [self.hostContentView addSubview:_patterView];

        kWeakSelf
        [_patterView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(kScaleWidth(220));
            make.height.mas_equalTo(kScaleWidth(64));
            make.centerX.equalTo(weakSelf);
            make.top.equalTo(weakSelf.qyParm_announcementButton.mas_bottom);
        }];
    }
    return _patterView;
}

//拍卖房
-(SaleTopView *)saleView{
    if(!_saleView){
        _saleView = [[SaleTopView alloc] initWithFrame:CGRectZero];
        [self.hostContentView addSubview:_saleView];
        kWeakSelf
        [_saleView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.offset(kScaleWidth(200));
            make.height.offset(kScaleWidth(80));
            make.centerX.equalTo(weakSelf);
            make.top.equalTo(weakSelf.qyParm_announcementButton.mas_bottom);
        }];
    }
    return _saleView;
}


-(UIButton *)patterGameBtn{
    if (!_patterGameBtn){
        _patterGameBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(10) title:kstrForMat(@" ", @"玩法")];
        [_patterGameBtn setImage:[UIImage imageNamed:kHMD("patter_game")] forState:(UIControlStateNormal)];
        [_patterGameBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            [QYCLA_MGJRouter openURL:qyParm_MCORoomPaiPaiRuleRouter];
        }];
        [self addSubview:_patterGameBtn];
        kWeakSelf
        [self.patterGameBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(weakSelf.qyParm_hotBtn);
            make.right.equalTo(weakSelf.qyParm_hotBtn.mas_left).offset(-kScaleWidth(12));
        }];
    }
    return _patterGameBtn;
}


@end
