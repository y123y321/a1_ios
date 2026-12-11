
#import "QYCLA_PublicHotChatHeadlineView.h"
#import "QYCLA_PublicHeadlineModel.h"
#import "QYCLA_GradientLabel.h"
#import "QYCLA_XZLevelLabelView.h"
#import "WHC_AutoLayout.h"

@interface YZEPublicHotChatHeadlineInfoView : UIView

@property (nonatomic, weak) UIImageView *qyParm_infoImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *nickname;

@property (nonatomic, weak) YYLabel *qyParm_contentText;

@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_levelView;

@end


@implementation YZEPublicHotChatHeadlineInfoView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}





- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_infoImageView = [[UIImageView alloc] init];
    qyParm_infoImageView.image = kIMAGEMake(kHMD("hotchat_user_bg"));


    self.qyParm_infoImageView = qyParm_infoImageView;
   
   
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    [self addSubview:qyParm_infoImageView];

    
    UILabel *nickname = [[UILabel alloc] init];
    nickname.textAlignment = NSTextAlignmentCenter;
    nickname.font = kGlobelRegularFont(12);
    nickname.textColor = kColor(0xffffff);
    [self addSubview:nickname];
    self.nickname = nickname;
    
    
    
    QYCLA_XZLevelLabelView *view = [[QYCLA_XZLevelLabelView alloc] init];
    [self addSubview:view];
    self.qyParm_levelView = view;
    
    YYLabel *text = [[YYLabel alloc] init];
    text.backgroundColor = [UIColor clearColor];
    self.qyParm_contentText = text;
    [self addSubview:text];
    
    qyParm_infoImageView.whc_LeftSpace(4).whc_CenterY(0).whc_Size(kScaleWidth(88), kScaleWidth(88));
    qyParm_avatarImageView.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_CenterToView(CGPointZero, qyParm_infoImageView);
    nickname.whc_LeftSpaceToView(4, qyParm_infoImageView).whc_TopSpaceEqualView(qyParm_avatarImageView).whc_Height(kScaleWidth(20));
    view.whc_LeftSpaceToView(4, nickname).whc_CenterYToView(0, nickname);
    
    [text mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(nickname);
        make.top.equalTo(nickname.mas_bottom).offset(kScaleWidth(7));
        make.right.offset(-kScaleWidth(12));
        make.bottom.mas_lessThanOrEqualTo(-kScaleWidth(6));
    }];
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(30)];

}

- (void)qyFunc_setViewDataWithModel:(QYCLA_PublicHeadlineModel *)model {
    
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.nickname.text = model.user_nickname;
    
    
    [self.qyParm_levelView setLevle:model.user_rich_level qyParm_user_charm_level:model.user_charm_level KnighthoodUrl:model.user_nobility_source];
    NSMutableAttributedString *content =  [model.msg_content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(10) scalePercent:0.75].mutableCopy;
    content.yy_font = kGlobelRegularFont(12);
    content.yy_color = kColor(0xffffff);
    content.yy_lineSpacing = kScaleWidth(8);
    
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(250), 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:content];
    self.qyParm_contentText.textLayout = attributedLayout;
}

- (void)layoutSubviews {
    [super layoutSubviews];
}

@end

@interface QYCLA_PublicHotChatHeadlineView ()

@property (nonatomic, weak) UIImageView *qyParm_backImageView;
@property (nonatomic, strong) YZEPublicHotChatHeadlineInfoView *qyParm_infoView;
@property (nonatomic, strong) QYCLA_PublicHeadlineModel *model;
@property (nonatomic, weak) QYCLA_GradientLabel *qyParm_timeLabel;

@property (nonatomic, weak) UILabel *qyParm_noneLab;

@property (nonatomic, strong) dispatch_source_t qyParm_roomTimer;
@property (nonatomic, assign) NSInteger duration;
@end

@implementation QYCLA_PublicHotChatHeadlineView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
        self.backgroundColor = [UIColor clearColor];
    }
    return self;
}

- (YZEPublicHotChatHeadlineInfoView *)qyParm_infoView{
    if (!_qyParm_infoView) {
        YZEPublicHotChatHeadlineInfoView *qyParm_infoView = [[YZEPublicHotChatHeadlineInfoView alloc] init];
        [qyParm_infoView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_homepage)]];
        _qyParm_infoView = qyParm_infoView;
    }
    return _qyParm_infoView;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backImageView = [[UIImageView alloc] init];
    qyParm_backImageView.image = kIMAGEMake(kHMD("hotchat_bg"));


    [self addSubview:qyParm_backImageView];
    self.qyParm_backImageView = qyParm_backImageView;

    
   
    [self addSubview:self.qyParm_infoView];
    
    self.qyParm_infoView.hidden = true;
    
    QYCLA_GradientLabel *qyParm_timeLabel = [[QYCLA_GradientLabel alloc] init];
    qyParm_timeLabel.qyParm_gradientType = YZEGradientTypeTopToBottom;
    qyParm_timeLabel.qyParm_gradientColorArrays = @[kColor(0xFF848A), kColor(0xFF68B3)];
    qyParm_timeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kColor(0xFEFEFE);
    [self addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    qyParm_timeLabel.hidden = true;
    
    UILabel *lab = [UILabel new];
    lab.text = @"当前无人上头条，赶紧来抢占～";
    lab.font = kGlobelRegularFont(14);
    lab.textColor = [UIColor whiteColor];
    [self addSubview:lab];
    lab.whc_Center(0, 0);
    self.qyParm_noneLab = lab;
    
    
    self.qyParm_backImageView.whc_Size(kScaleWidth(353), kScaleWidth(162)).whc_Center(0, 0);
    self.qyParm_infoView.whc_Size(kScaleWidth(320), kScaleWidth(100)).whc_Center(0, 0);
    
    
    self.qyParm_timeLabel.whc_TopSpaceEqualViewOffset(self.qyParm_infoView, 5).whc_RightSpaceEqualView(self.qyParm_infoView).whc_Height(kScaleWidth(18));

}

- (void)qyFunc_hideView{
    self.qyParm_infoView.hidden = true;
    self.qyParm_timeLabel.hidden = true;
    self.qyParm_noneLab.hidden = false;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_PublicHeadlineModel *)model {
    self.model = model;
    [self.qyParm_infoView qyFunc_setViewDataWithModel:model];
    
    if (model.duration >= 60) {
        self.duration = model.duration;
        [self qyFunc_addHeartBeat];
    }
    
    self.qyParm_infoView.hidden = false;
    self.qyParm_timeLabel.hidden = false;
    self.qyParm_noneLab.hidden = true;
    [self qyFunc_updateTimeLabel];
}

- (void)qyFunc_updateTimeLabel {
    
    
    if (self.duration < 60) {
        self.qyParm_timeLabel.hidden = true;
        
        [self qyFunc_removeHeartBeatTimer];
        
        
        
    } else {
        self.qyParm_timeLabel.hidden = false;


        NSInteger minute = self.duration / 60;
        NSInteger second = self.duration % 60;
        
        self.qyParm_timeLabel.text = [NSString stringWithFormat:kHMD("%02ld:%02ld"), minute, second];

        
    }
    
    
}

- (void)qyFunc_addHeartBeat {
    MJWeakSelf
    CGFloat perTime = 1.0;
    if (!self.qyParm_roomTimer) {
        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
        self.qyParm_roomTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
        uint64_t interval = (uint64_t)(perTime * NSEC_PER_SEC);
        dispatch_source_set_timer(self.qyParm_roomTimer, start, interval, 0.0 * NSEC_PER_SEC);
        dispatch_source_set_event_handler(self.qyParm_roomTimer, ^{
    
            weakSelf.duration -= perTime;
            
            dispatch_async(dispatch_get_main_queue(), ^{
                
                [weakSelf qyFunc_updateTimeLabel];
            });
        });
        dispatch_resume(self.qyParm_roomTimer);
    }
    

    
}


- (void)qyFunc_removeHeartBeatTimer {
    
    
    if (self.qyParm_roomTimer) {
        dispatch_cancel(self.qyParm_roomTimer);
        self.qyParm_roomTimer = nil;
    }
}


- (void)qyFunc_homepage {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.model.user_id];
}

- (void)qyFunc_deallocView {
    [self qyFunc_removeHeartBeatTimer];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self.qyParm_timeLabel qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft | UIRectCornerTopLeft cornerRadius:kScaleWidth(9)];

}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    kLog(@"---%@销毁了", self);
    
}

@end
