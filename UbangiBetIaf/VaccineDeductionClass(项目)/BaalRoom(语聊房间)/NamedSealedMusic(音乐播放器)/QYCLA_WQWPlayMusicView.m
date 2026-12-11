
#import "QYCLA_WQWPlayMusicView.h"
#import <JXCategoryView.h>

#import "WHC_AutoLayout.h"

#import "LEEAlert.h"
#import "QYCLA_HmHTTPConnection.h"
#import "QYCLA_HmTool.h"
#import <HTTPServer.h>
#import "QYCLA_AddMusicShowView.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_CustomSlider.h"
#import "QYCLA_VoiceRoomMusicTool.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>

#import "QYCLA_WQWMusicListVC.h"
#import "QYCLA_WQWMusicAllListVC.h"


@interface WQWRoomVoiceTuningView()<UIGestureRecognizerDelegate>
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_volumeSlider;
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_userVolumeSlider;
@property(nonatomic, copy) void (^changVoice)(BOOL isNone);

@property (nonatomic, weak) UIView *contentView;

@end

@implementation WQWRoomVoiceTuningView

- (void)qyFunc_addGesture {
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.contentView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.contentView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)showSoundView {
    [UIView animateWithDuration:0.3 animations:^{
        self.contentView.bottom = self.height;
    }];
}
- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kWidth, kHeight);
        [self setupUI];
        MJWeakSelf
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf qyFunc_hideView];
        }];
        tap.delegate = self;
        [self addGestureRecognizer:tap];
        [self showSoundView];
    }
    return self;
}

- (void)setupUI {
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, kHeight, kWidth, kScaleWidth(216))];
    view.backgroundColor = kWhiteColor;
    self.contentView = view;
    [view qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    [self addSubview:view];
    
    
    UILabel *lab1 = [UILabel new];
    lab1.text = @"人声调节";
    lab1.textColor = kTitleColor222;
    lab1.font = kRegularF14;
    [view addSubview:lab1];
    UILabel *lab2 = [UILabel new];
    lab2.text = @"音乐调节";
    lab2.textColor = kTitleColor222;
    lab2.font = kRegularF14;
    [view addSubview:lab2];
    lab2.whc_LeftSpace(kScaleWidth(24)).whc_TopSpace(kScaleWidth(24));
    lab1.whc_LeftSpace(kScaleWidth(24)).whc_TopSpace(kScaleWidth(116));


    QYCLA_CustomSlider *sli1 = [self newSlider];
    [sli1 addTarget:self action:@selector(qyFunc_userChanged:) forControlEvents:UIControlEventValueChanged];
    [view addSubview:sli1];
    self.qyParm_userVolumeSlider = sli1;
    

    QYCLA_CustomSlider *sli2 = [self newSlider];
    [sli2 addTarget:self action:@selector(qyFunc_volumeChanged:) forControlEvents:UIControlEventValueChanged];
    self.qyParm_volumeSlider = sli2;
    [view addSubview:sli2];
    
    sli2.whc_Width(kScaleWidth(215)).whc_CenterX(0).whc_TopSpace(kScaleWidth(68));
    sli1.whc_Width(kScaleWidth(215)).whc_CenterX(0).whc_TopSpace(kScaleWidth(160));

    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    sli2.value = musicModel.currentVolume;
    sli1.value = musicModel.captureVolume;
    
    for (int i =1 ; i<3; i++) {
        UIButton *but1 = [UIButton new];
        [but1 setBackgroundImage:kIMAGEMake(kHMD("icon_jianshaosy")) forState:UIControlStateNormal];

        UIButton *but2 = [UIButton new];
        [but2 setBackgroundImage:kIMAGEMake(kHMD("icon_zengjiasy")) forState:UIControlStateNormal];

        [view addSubview:but1];
        [view addSubview:but2];
        
        but1.whc_RightSpaceToView(kMargin16, sli2).whc_SizeWH(kScaleWidth(24));
        but2.whc_LeftSpaceToView(kMargin16, sli2).whc_SizeWH(kScaleWidth(24));
        if (i == 1) {
            but1.whc_CenterYToView(0, sli2);
            but2.whc_CenterYToView(0, sli2);
        }else{
            but1.whc_CenterYToView(0, sli1);
            but2.whc_CenterYToView(0, sli1);
        }
        but1.tag = i;
        but2.tag = i+1;
        [but1 addTarget:self action:i == 1?@selector(touchtop:):@selector(touchbot:) forControlEvents:UIControlEventTouchUpInside];
        [but2 addTarget:self action:i == 1?@selector(touchtop:):@selector(touchbot:) forControlEvents:UIControlEventTouchUpInside];
    }
}
- (void)touchtop:(UIButton *)but {
    [self changeslider:self.qyParm_volumeSlider :but.tag == 1];
    [self qyFunc_volumeChanged:self.qyParm_volumeSlider];
}
- (void)touchbot:(UIButton *)but {
    [self changeslider:self.qyParm_userVolumeSlider :but.tag == 2];
    [self qyFunc_userChanged:self.qyParm_userVolumeSlider];
}
- (void)changeslider:(UISlider *)sender :(BOOL)isleft {
    if (isleft) {
        if (sender.value < 5)
            sender.value = 0;
        else
            sender.value -= 5;
    }else{
        if (sender.value > 195)
            sender.value = 200;
        else
            sender.value += 5;
    }
}

- (void)qyFunc_volumeChanged:(UISlider *)sender {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    musicModel.currentVolume = sender.value;
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer setVolume:sender.value];
    
    if (self.changVoice) {
        self.changVoice(sender.value == 0);
    }
    kLog(@"音量--%f", sender.value);
}
- (void)qyFunc_userChanged:(UISlider *)sender {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    musicModel.captureVolume = sender.value;
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    kLog(@"-----------人音量--%f", sender.value);
    [[ZegoExpressEngine sharedEngine] setCaptureVolume:sender.value];
    
}

- (QYCLA_CustomSlider *)newSlider {
    QYCLA_CustomSlider *qyParm_volumeSlider = [[QYCLA_CustomSlider alloc] init];
    qyParm_volumeSlider.maximumValue = 200.0;
    qyParm_volumeSlider.minimumValue = 0;
    [qyParm_volumeSlider setThumbImage:kIMAGEMake(kHMD("icon_slider_yuan")) forState:UIControlStateNormal];

    qyParm_volumeSlider.minimumTrackTintColor = kThemeColor;
    qyParm_volumeSlider.maximumTrackTintColor = kColor(0xEDEDED);
    return qyParm_volumeSlider;
}
- (void)dealloc{
    
}
@end

@interface WQWPlayMusicTuningView:UIView
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_volumeSlider;
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_userVolumeSlider;

@property(nonatomic, copy) void (^changVoice)(BOOL isNone);

@end
@implementation WQWPlayMusicTuningView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("icon_voicebg")];

    [self addSubview:img];
    img.whc_Size(kScaleWidth(52), kScaleWidth(132)).whc_TopSpace(0).whc_CenterX(0);
    

    
    UIView *bgView = [UIView new];
    [self addSubview:bgView];

    QYCLA_CustomSlider *sli2 = [self newSlider];
    [sli2 addTarget:self action:@selector(qyFunc_volumeChanged:) forControlEvents:UIControlEventValueChanged];
    self.qyParm_volumeSlider = sli2;
    
    [bgView addSubview:sli2];
    [sli2 whc_AutoSize:0 top:0 right:0 bottom:0];
    
    bgView.frame = CGRectMake(-kScaleWidth(52/2 - 6), kScaleWidth(91/2 - 9), kScaleWidth(91),kScaleWidth(52));
    bgView.transform = CGAffineTransformMakeRotation(-M_PI_2);


    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    sli2.value = musicModel.currentVolume;
}
- (void)qyFunc_volumeChanged:(UISlider *)sender {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    musicModel.currentVolume = sender.value;
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer setVolume:sender.value];
    
    if (self.changVoice) {
        self.changVoice(sender.value == 0);
    }
    kLog(@"音量--%f", sender.value);
}
- (void)qyFunc_userChanged:(UISlider *)sender {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    musicModel.captureVolume = sender.value;
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    kLog(@"-----------人音量--%f", sender.value);
    [[ZegoExpressEngine sharedEngine] setCaptureVolume:sender.value];
    
}

- (QYCLA_CustomSlider *)newSlider {
    QYCLA_CustomSlider *qyParm_volumeSlider = [[QYCLA_CustomSlider alloc] init];
    qyParm_volumeSlider.maximumValue = 200.0;
    qyParm_volumeSlider.minimumValue = 0;
    [qyParm_volumeSlider setThumbImage:[kIMAGEMake(kHMD("icon_slider_yuan")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];

    qyParm_volumeSlider.minimumTrackTintColor = kThemeColor;
    qyParm_volumeSlider.maximumTrackTintColor = kColor(0xEDEDED);
    return qyParm_volumeSlider;
}
@end



@interface QYCLA_WQWPlayMusicView()<UIGestureRecognizerDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>{
    HTTPServer *qyParm_httpServer;
}

@property (nonatomic, weak) UIView *containerView;

@property (nonatomic, strong)JXCategoryTitleView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property(nonatomic, strong) NSArray *vcArray;



@property(nonatomic, weak) UIView *bottomPlayView;
@property(nonatomic, weak) UIButton *qyParm_playBtn;
@property(nonatomic, weak) UIButton *qyParm_playModeBtn;

@property(nonatomic, weak) WQWPlayMusicTuningView *qyParm_voiceView;
@property(nonatomic, weak) UIButton *qyParm_rightButton;
@end

@implementation QYCLA_WQWPlayMusicView


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
        [self qyFunc_setData];
        
        QYCLA_WQWMusicListVC *vc = [QYCLA_WQWMusicListVC new];
        vc.qyParm_playBtn = self.qyParm_playBtn;

        QYCLA_WQWMusicAllListVC *vc2 = [QYCLA_WQWMusicAllListVC new];
        self.vcArray = @[vc,vc2];

    }
    return self;
}

- (void)qyFunc_setUpView {

    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(400);
    UIView *containerView = [UIView new];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    
    
    

    [containerView addSubview:self.qyParm_listContainerView];
    [containerView addSubview:self.qyParm_myCateView];
    self.qyParm_myCateView.listContainer = self.qyParm_listContainerView;
    
    self.qyParm_myCateView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kScaleWidth(10)).whc_Height(40);
    [self.qyParm_listContainerView whc_AutoSize:0 top:45+kScaleWidth(10) right:0 bottom:kScaleWidth(78)];

    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight cornerRadius:kScaleWidth(18)];
    


    UIButton *but = [UIButton new];
    [self.containerView addSubview:but];
    kCornerViewBorderRadius(but, kScaleWidth(12), 0, kThemeColor);
    [but setImage:[[kIMAGEMake(kHMD("allnotc_coin+"))kkkimageWithTintColor:kWhiteColor] imageByResizeToSize:CGSizeMake(kScaleWidth(16), kScaleWidth(16))] forState:UIControlStateNormal];

    [but setBackgroundColor:kThemeColor];
    but.whc_RightSpace(kMargin16).whc_CenterYToView(0, self.qyParm_myCateView).whc_SizeWH(kScaleWidth(24));
    [but addTarget:self action:@selector(touchAdd) forControlEvents:UIControlEventTouchUpInside];


    [self addPlayView];

    
    self.bottomPlayView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(78));

}


- (void)qyFunc_addGesture {
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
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



- (void)addPlayView {
    UIView *view = [UIView new];
    self.bottomPlayView = view;
    [self.containerView addSubview:view];
    view.layer.borderColor = kLineColor.CGColor;
    view.layer.borderWidth = 1;
    view.backgroundColor = kWhiteColor;
    
    UIButton *qyParm_sortButton = [[UIButton alloc] init];
    [qyParm_sortButton addTarget:self action:@selector(qyFunc_musicSort) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:qyParm_sortButton];
    self.qyParm_playModeBtn = qyParm_sortButton;
    qyParm_sortButton.whc_CenterY(0).whc_LeftSpace(kScaleWidth(30));
    
    
    UIButton *qyParm_playButton = [[UIButton alloc] init];
    [qyParm_playButton setImage:[kIMAGEMake(kHMD("icon_music_play")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];

    [qyParm_playButton setImage:[kIMAGEMake(kHMD("icon_music_pause"))kkkimageWithTintColor:kThemeColor]  forState:UIControlStateSelected];

    [view addSubview:qyParm_playButton];
    self.qyParm_playBtn = qyParm_playButton;
    qyParm_playButton.whc_CenterX(0).whc_CenterY(0);
    
    UIButton *left1Button = [[UIButton alloc] init];
    [left1Button setImage:[kIMAGEMake(kHMD("icon_music_before"))kkkimageWithTintColor:kThemeColor]  forState:UIControlStateNormal];

    [left1Button addTarget:self action:@selector(qyFunc_playUp) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:left1Button];
    left1Button.whc_RightSpaceToView(kScaleWidth(40), qyParm_playButton).whc_CenterY(0);
    
    UIButton *right1Button = [[UIButton alloc] init];
    [right1Button setImage:[kIMAGEMake(kHMD("icon_music_after"))kkkimageWithTintColor:kThemeColor]  forState:UIControlStateNormal];

    [right1Button addTarget:self action:@selector(qyFunc_playDown) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:right1Button];
    right1Button.whc_LeftSpaceToView(kScaleWidth(40), qyParm_playButton).whc_CenterY(0);

    UIButton *qyParm_rightButton = [[UIButton alloc] init];
    [qyParm_rightButton setImage:kIMAGEMake(kHMD("icon_voice1")) forState:UIControlStateNormal];

    [qyParm_rightButton setImage:kIMAGEMake(kHMD("icon_voice2")) forState:UIControlStateSelected];


    [qyParm_rightButton addTarget:self action:@selector(qyFunc_musicRightClick) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:qyParm_rightButton];
    qyParm_rightButton.whc_CenterY(0).whc_RightSpace(kScaleWidth(30));
    self.qyParm_rightButton = qyParm_rightButton;
    [self qyParm_voiceView];
}



- (void)qyFunc_setData {

    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    NSArray *arr = @[kHMD("icon_liebiao_play"),kHMD("icon_singe_play"),kHMD("icon_suiji_play")];

    [self.qyParm_playModeBtn setImage:[kIMAGEMake(arr[musicModel.sortType]) kkkimageWithTintColor:kColor(0xACACAC)] forState:UIControlStateNormal];

}



- (void)qyFunc_playUp {
    QYCLA_WQWMusicListVC *vc = self.qyParm_listContainerView.validListDict[@(0)];
    [vc qyFunc_playUp];
}

- (void)qyFunc_playDown {
    QYCLA_WQWMusicListVC *vc = self.qyParm_listContainerView.validListDict[@(0)];
    [vc qyFunc_playDown];
}

- (void)hiddenVoice {
    [[self.containerView viewWithTag:888] removeFromSuperview];
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_voiceView.mj_y = self.containerView.height;
        self.qyParm_voiceView.alpha = 0;
    }];
}

- (void)qyFunc_musicRightClick {
    if ([self.containerView viewWithTag:888]) {
        [self hiddenVoice];
        return;
    }
    UIView *view = [UIView new];
    view.tag = 888;
    [self.containerView addSubview:view];
    view.userInteractionEnabled = true;
    [view addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [self hiddenVoice];
    }]];
    [view whc_AutoSize:0 top:0 right:0 bottom:0];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_voiceView.mj_y = self.containerView.height-kScaleWidth(132 + 45);
        self.qyParm_voiceView.alpha = 1;
    } completion:^(BOOL finished) {
        [self.containerView bringSubviewToFront:self.qyParm_voiceView];
    }];


    
}

- (WQWPlayMusicTuningView *)qyParm_voiceView{
    if (!_qyParm_voiceView) {
        WQWPlayMusicTuningView *show = [[WQWPlayMusicTuningView alloc]initWithFrame:CGRectMake(kWidth - kScaleWidth(52+15), self.containerView.height, kScaleWidth(52), kScaleWidth(132))];
        [self.containerView addSubview:show];
        MJWeakSelf
        [show setChangVoice:^(BOOL isNone) {
            weakSelf.qyParm_rightButton.selected = isNone;
        }];
        _qyParm_voiceView = show;
    }
    return _qyParm_voiceView;
}



- (void)qyFunc_musicSort {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    NSString *qyParm_str = @"列表循环";
    if (musicModel.sortType == YZEMyMusicSortRandom) {
        musicModel.sortType = YZEMyMusicSortCycle;
    } else if (musicModel.sortType == YZEMyMusicSortSingle) {
        musicModel.sortType = YZEMyMusicSortRandom;
        qyParm_str = @"随机播放";
    } else if (musicModel.sortType == YZEMyMusicSortCycle) {
         musicModel.sortType = YZEMyMusicSortSingle;
        qyParm_str = @"单曲循环";
    }
    [Toast showTipsViewWithString:qyParm_str];
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    [self qyFunc_setData];
}




- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    return self.vcArray[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
}


- (JXCategoryTitleView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleView *qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        qyParm_categoryView.titles = @[@"我的歌单",@"一起听"];
        qyParm_categoryView.delegate = self;
        qyParm_categoryView.averageCellSpacingEnabled = false;
        
        qyParm_categoryView.titleSelectedColor = kTitleColor222;
        qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        qyParm_categoryView.titleColor = kTitleColor999;
        qyParm_categoryView.titleColorGradientEnabled = YES;
        qyParm_categoryView.titleLabelZoomEnabled = YES;
        qyParm_categoryView.titleLabelZoomScale = 1.2;

        qyParm_categoryView.cellSpacing = 30;
        qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}




- (void)touchAdd {
    [self initServer];
}

- (void)initServer {
    qyParm_httpServer = [[HTTPServer alloc] init];
    [qyParm_httpServer setType:kHMD("_http._tcp.")];

    NSString *webPath = [[NSBundle mainBundle] resourcePath];
    [qyParm_httpServer setDocumentRoot:webPath];
    [qyParm_httpServer setConnectionClass:[QYCLA_HmHTTPConnection class]];
    [qyParm_httpServer setPort:80];
    NSError *error;
    if ([qyParm_httpServer start:&error]) {
        kLog(@"IP: %@:%hu", [QYCLA_HmTool getIPAddress:YES], [qyParm_httpServer listeningPort]);
        [self showMusicView];
    }else {
        [Toast showTipsViewWithString:@"网络连接失败，请检查您的网络"];
    }
}

- (void)showMusicView {
    QYCLA_AddMusicShowView *show = [[QYCLA_AddMusicShowView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(290), kScaleWidth(360))];
    
    show.qyParm_ipAddress = [QYCLA_HmTool getIPAddress:YES];
    
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(show)
    .LeeMaxWidth(show.width)
    .LeeClickBackgroundClose(false)
    .LeeCloseComplete(^{
        [self->qyParm_httpServer stop];
    })
    .LeeShow();
}







- (void)qyFunc_hideView {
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


- (void)dealloc{
    kLog(@"音乐销毁");
}


@end

