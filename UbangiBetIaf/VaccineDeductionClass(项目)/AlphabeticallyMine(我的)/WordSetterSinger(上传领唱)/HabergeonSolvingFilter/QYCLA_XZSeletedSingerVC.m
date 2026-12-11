
#import "QYCLA_XZSeletedSingerVC.h"
#import "QYCLA_XZRecordSusheaderView.h"
#import "QYCLA_LFvideoButtonView.h"
#import "QYCLA_XZMinilyricsView.h"
#import "UILabel+YBAttributeTextTapAction.h"

#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHAvRelationTool.h"

#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_XZCerBottomView.h"
#import "QYCLA_MLMenuView.h"
#import "QYCLA_XZLeadSingerMainVC.h"

@interface QYCLA_XZSeletedSingerVC ()<LFvideoButtonDelegate,XZCerBottomViewDelegate>

@property (strong, nonatomic) QYCLA_XZMinilyricsView *minilyricsView;

@property (strong, nonatomic) QYCLA_XZRecordSusheaderView *qyParm_sucessView;

@property (strong, nonatomic) QYCLA_LFvideoButtonView *bottomView;

@property (strong, nonatomic) QYCLA_XZCerBottomView *qyParm_cerBottomView;

@property (strong, nonatomic) QYCLA_MLMenuView *qyParm_menuView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) UIButton *qyParm_protocolBtn;
@property (nonatomic, copy) NSString *qyParm_localPath;
@property (nonatomic, copy) NSString *qyParm_voiceLocalUrl;
@property (nonatomic, assign) BOOL isPlaying;

@end

@implementation QYCLA_XZSeletedSingerVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    
    [self initUI];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(applicationWillResignActive:)
                                                 name:UIApplicationWillResignActiveNotification object:nil];
}

- (void)applicationWillResignActive:(NSNotification *)info {
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
    if (self.qyParm_leadModel.leader_status != XZLeadStatusWait_challenge && self.qyParm_leadModel.leader_status != XZLeadStatusWait_leader) {
        self.qyParm_cerBottomView.qyParm_playBtn.selected = false;
    }
}

- (void)initUI {
    
    self.gk_navTitle = @"选择领唱";
    self.gk_backStyle = GKNavigationBarBackStyleWhite;


    self.view.backgroundColor = [UIColor whiteColor];
    UIImageView *qyParm_bgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg_recording")]];

    qyParm_bgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_bgView];
    
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self.minilyricsView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight);
        make.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(300));
    }];
    
    [self.qyParm_sucessView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight);
        make.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(300));
    }];
    
    [self bottomView];
    
    [self setupProto];
    
    if (self.qyParm_isChange) {
        self.titles = @[@"删除"];
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(moreAction) image:kHMD("icon_other")];

        return;
    }
    
    if (self.qyParm_leadModel.leader_status == XZLeadStatusLeader_check || self.qyParm_leadModel.leader_status == XZLeadStatusLeader_success ||
        self.qyParm_leadModel.leader_status == XZLeadStatusChallenge_success ||
        self.qyParm_leadModel.leader_status == XZLeadStatusLeader_over) {
        self.bottomView.alpha = 0;
        self.qyParm_cerBottomView.alpha = 1;
        self.qyParm_cerBottomView.qyParm_isChallenge = self.qyParm_leadModel.leader_status == XZLeadStatusLeader_over;
    }
    
    if (self.qyParm_leadModel.leader_status == XZLeadStatusLeader_failed || self.qyParm_leadModel.leader_status == XZLeadStatusChallenge_failed) {
        self.bottomView.alpha = 0;
        self.qyParm_cerBottomView.alpha = 1;
        self.qyParm_cerBottomView.qyParm_isChallenge = true;
    }
    
    if (self.qyParm_leadModel.leader_status == XZLeadStatusLeader_success ||
        self.qyParm_leadModel.leader_status == XZLeadStatusChallenge_success) {
        self.titles = @[@"重录",@"删除"];
    } else if (self.qyParm_leadModel.leader_status == XZLeadStatusLeader_over || self.qyParm_leadModel.leader_status == XZLeadStatusLeader_failed || self.qyParm_leadModel.leader_status == XZLeadStatusChallenge_failed) {
        self.titles = @[@"删除"];
    }
    
    if (self.titles.count > 0) {
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(moreAction) image:kHMD("icon_other")];

    }
}

- (void)back {
    BOOL qyParm_isHave;
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:[QYCLA_XZLeadSingerMainVC class]]) {
            [self.navigationController popToViewController:controller animated:YES];
            return;
        }
    }
   
    
    if (!qyParm_isHave) {
        [self.navigationController popViewControllerAnimated:true];
    }
}

- (void)moreAction {
    
    MJWeakSelf;
    self.qyParm_menuView = [[QYCLA_MLMenuView alloc] initWithFrame:CGRectMake(kWidth - kScaleWidth(116), 0, kScaleWidth(100), kScaleWidth(72)) WithTitles:self.titles WithImageNames:nil WithMenuViewOffsetTop:kNavigationBarHeight];
    [self.qyParm_menuView setMenuViewBackgroundColor:[UIColor whiteColor]];
    self.qyParm_menuView.font = kGlobelRegularFont(14);
    self.qyParm_menuView.titleColor = kColor(0x2b273a);
    self.qyParm_menuView.separatorColor = [UIColor clearColor];
    [self.qyParm_menuView showMenuEnterAnimation:(MLEnterAnimationStyleTop)];
    
    self.qyParm_menuView.qyParm_didSelectBlock = ^(NSInteger index) {
        if (self.titles.count > 1) {
            if (index == 0) {
                [QYCLA_CZHAvRelationTool czh_stopAudio];
                [weakSelf qyFunc_returnButtonClicked];
            } else {
                [weakSelf removeRecoding];
            }
        } else {
            [weakSelf removeRecoding];
        }
        
    };
}

- (void)removeRecoding {
    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/delMyChallenge") pamameters:@{kHMD("music_question_id") : self.qyParm_leadModel.music_question_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        [Toast showTipsViewWithString:@"删除成功~"];
        
        if (weakSelf.qyParm_delAction) {
            weakSelf.qyParm_delAction(weakSelf.qyParm_leadModel);
        }
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.navigationController popViewControllerAnimated:true];
        });
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

- (void)qyFunc_videoEndWithTime:(NSInteger)time {
    
    [UIView animateWithDuration:0.5 animations:^{
        self.minilyricsView.alpha = 0;
    } completion:^(BOOL finished) {
        self.qyParm_sucessView.alpha = 1;
    }];
    
    self.qyParm_protocolBtn.hidden = false;
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord]; 
}

- (void)qyFunc_videoBegin {
    
    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
    self.qyParm_localPath = [QYCLA_CZHFileManager czh_filePath];
    kLog(@"开始录音---%@---", self.qyParm_localPath);
    [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:self.qyParm_localPath];
    
}

- (void)qyFunc_returnButtonClicked {
    
    [UIView animateWithDuration:0.5 animations:^{
        self.qyParm_sucessView.alpha = 0;
        self.qyParm_cerBottomView.alpha = 0;
    } completion:^(BOOL finished) {
        self.minilyricsView.alpha = 1;
        self.bottomView.alpha = 1;
    }];
    
    self.qyParm_protocolBtn.hidden = true;
}

- (void)qyFunc_addMusicButtonClickedWithPlaying:(BOOL)isPalying {
    if (isPalying) {
        [self.qyParm_sucessView Start];
        MJWeakSelf;
        dispatch_async(dispatch_get_global_queue(0, 0), ^{
            if (self.isPlaying) {
                [QYCLA_CZHAvRelationTool czh_continueAudio];
            } else {
                weakSelf.isPlaying = false;
                [QYCLA_CZHAvRelationTool czh_playAudioWithLocalPath:weakSelf.qyParm_localPath qyParm_finishPlayingHandler:^{
                    [weakSelf.qyParm_sucessView stop];
                    [weakSelf.bottomView settingPlayStaus];
                }];
            }
        });
    } else {
        self.isPlaying = true;
        [QYCLA_CZHAvRelationTool czh_pauseAudio];
        [self.qyParm_sucessView stop];
    }
}

- (void)qyFunc_addNetworkMusicButtonClickedWithPlaying:(BOOL)isPalying {
    
    MJWeakSelf;
    if (isPalying) {
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:self.qyParm_leadModel.music_lead_source qyParm_finishPlayingHandler:^{
            weakSelf.qyParm_cerBottomView.qyParm_playBtn.selected = false;
        }];
    } else {
        [QYCLA_CZHAvRelationTool czh_pauseAudio];
    }
    
}

- (void)qyFunc_confirmButtonClickedWithTime:(NSString *)time {
    
    if (!self.qyParm_protocolBtn.selected) {
        [Toast showTipsViewWithString:@"请阅读并同意《上传领唱须知》"];
        return;
    }
    
    MJWeakSelf;
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定上传领唱？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
        [weakSelf updateVicoeTime:time path:self.qyParm_localPath];
    }];

    
}


- (void)updateVicoeTime:(NSString *)time path:(NSString *)path {
    
    MJWeakSelf;
    NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:path];
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        weakSelf.qyParm_voiceLocalUrl = qyParm_urlString;
        [weakSelf uploadSingerInfoWithVoiceUrl:weakSelf.qyParm_voiceLocalUrl];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } progressHandler:^(CGFloat progress) {
        
    } showLoading:YES];
    
}

- (void)uploadSingerInfoWithVoiceUrl:(NSString *)url {
    
    MJWeakSelf;
    NSDictionary *qyParm_dict = @{
        @"music_question_id" : self.qyParm_leadModel.music_question_id,
        @"music_source" : url
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/upload") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        [Toast showTipsViewWithString:@"上传成功~"];
        
        if (self.qyParm_upDateAction) {
            self.qyParm_upDateAction(self.qyParm_leadModel);
        }
        
        self.qyParm_leadModel.leader_status = XZLeadStatusLeader_check;
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            QYCLA_XZSeletedSingerVC *vc = [[QYCLA_XZSeletedSingerVC alloc] init];
            self.qyParm_leadModel.leader_status = XZLeadStatusLeader_check;
            self.qyParm_leadModel.music_lead_source = url;
            vc.qyParm_leadModel = self.qyParm_leadModel;
            [self.navigationController pushViewController:vc animated:true];
        });
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}

- (QYCLA_XZRecordSusheaderView *)qyParm_sucessView {
    if (!_qyParm_sucessView) {
        _qyParm_sucessView = [[QYCLA_XZRecordSusheaderView alloc] init];
        _qyParm_sucessView.qyParm_songName = self.qyParm_leadModel.music_name;
        _qyParm_sucessView.alpha = 0;
        [self.view addSubview:_qyParm_sucessView];
    }
    return _qyParm_sucessView;
}

- (QYCLA_LFvideoButtonView *)bottomView {
    if (!_bottomView) {
        _bottomView = [[QYCLA_LFvideoButtonView alloc] initWithOriginY:kHeight * 0.65];
        _bottomView.delegate = self;
        [self.view addSubview:_bottomView];
    }
    return _bottomView;
}

- (QYCLA_XZCerBottomView *)qyParm_cerBottomView {
    if (!_qyParm_cerBottomView) {
        _qyParm_cerBottomView = [[QYCLA_XZCerBottomView alloc] init];
        _qyParm_cerBottomView.delegate = self;
        [self.view addSubview:_qyParm_cerBottomView];
        
        [_qyParm_cerBottomView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.view).offset(kHeight * 0.65);
            make.centerX.equalTo(self.view);
            make.size.mas_equalTo(CGSizeMake(kWidth, kScaleWidth(140)));
        }];
    }
    return _qyParm_cerBottomView;
}

- (QYCLA_XZMinilyricsView *)minilyricsView {
    if (!_minilyricsView) {
        _minilyricsView = [[QYCLA_XZMinilyricsView alloc] init];
        _minilyricsView.qyParm_leadModel = self.qyParm_leadModel;
        [self.view addSubview:_minilyricsView];
    }
    return _minilyricsView;
}

- (void)setupProto {
    
    MJWeakSelf;
    self.qyParm_protocolBtn = [[UIButton alloc] init];
    [self.qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_normol_cer")] forState:(UIControlStateNormal)];

    [self.qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_seleted_cer")] forState:(UIControlStateSelected)];

    self.qyParm_protocolBtn.titleLabel.font = kGlobelMediumFont(12);
    [self.view addSubview:self.qyParm_protocolBtn];
    [self.qyParm_protocolBtn setTitle:@"  提交即表示阅读并同意《上传领唱须知》" forState:(UIControlStateNormal)];
    
    [self.qyParm_protocolBtn.titleLabel setQyParm_enabledTapEffect:false];
    [self.qyParm_protocolBtn.titleLabel qyFunc_addAttributeTapActionWithStrings:@[@"《上传领唱须知》"] tapClicked:^(NSString *string, NSRange range, NSInteger index) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:  [qyParm_MCOUpLeaderPtotocol qyFunc_returnWebUrl]];

    }];
    
    [self.qyParm_protocolBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  _Nonnull sender) {
        sender.selected = !sender.selected;
        [weakSelf setColor];
    }];
    self.qyParm_protocolBtn.frame = CGRectMake(0, self.view.height - (kScaleWidth(55) + kStatusBarHeight), kWidth, kScaleWidth(25));
    [weakSelf setColor];
    
    self.qyParm_protocolBtn.hidden = true;
}

- (void)setColor {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:@"  提交即表示阅读并同意"];
        baseString.yy_color = kRGBColor(0xffffff, 0.7);
        
        NSMutableAttributedString *baseString1 = [[NSMutableAttributedString alloc] initWithString:@"《上传领唱须知》"];
        baseString1.yy_color = kColor(0xffffff);
        [baseString appendAttributedString:baseString1];
        
        [self.qyParm_protocolBtn.titleLabel setAttributedText:baseString];
    });
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
 
}


@end
