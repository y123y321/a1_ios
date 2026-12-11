
#import "QYCLA_XZCerBottomView.h"
#import "QYCLA_SPButton.h"

@interface QYCLA_XZCerBottomView ()



@property (strong, nonatomic) QYCLA_SPButton *qyParm_rerecordingBtn;

@end

@implementation QYCLA_XZCerBottomView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_playBtn = [[QYCLA_SPButton alloc] init];
    self.qyParm_playBtn.imagePosition = SPButtonImagePositionTop;
    self.qyParm_playBtn.imageTitleSpace = 10;
    self.qyParm_playBtn.imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.qyParm_playBtn setImage:[UIImage imageNamed:kHMD("icon_audition")] forState:(UIControlStateNormal)];

    [self.qyParm_playBtn setImage:[UIImage imageNamed:kHMD("icon_suspend")] forState:(UIControlStateSelected)];

    [self.qyParm_playBtn setTitle:@"试听" forState:(UIControlStateNormal)];
    [self.qyParm_playBtn setTitle:@"暂停" forState:(UIControlStateSelected)];
    [self.qyParm_playBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    self.qyParm_playBtn.titleLabel.font = kGlobelRegularFont(14);
    [self.qyParm_playBtn addTarget:self action:@selector(addMusicClicked:) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:self.qyParm_playBtn];
    
    [self.qyParm_playBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
    }];
    
    self.qyParm_rerecordingBtn = [[QYCLA_SPButton alloc] init];
    self.qyParm_rerecordingBtn.imagePosition = SPButtonImagePositionTop;
    self.qyParm_rerecordingBtn.imageTitleSpace = 10;
    self.qyParm_rerecordingBtn.imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.qyParm_rerecordingBtn setImage:[UIImage imageNamed:kHMD("icon_rerecord")] forState:(UIControlStateNormal)];

    [self.qyParm_rerecordingBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    self.qyParm_rerecordingBtn.titleLabel.font = kGlobelRegularFont(12);
    [self.qyParm_rerecordingBtn setTitle:@"重录" forState:(UIControlStateNormal)];
    [self.qyParm_rerecordingBtn addTarget:self action:@selector(RerecordingAction) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:self.qyParm_rerecordingBtn];
    self.qyParm_rerecordingBtn.hidden = true;
    
    [self.qyParm_rerecordingBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.centerX.equalTo(self).multipliedBy(1.5);
    }];
    
    
    
}

- (void)addMusicClicked:(UIButton *)sender{
    
    sender.selected = !sender.selected;
    if ([self.delegate respondsToSelector:@selector(qyFunc_addNetworkMusicButtonClickedWithPlaying:)]) {
        [self.delegate qyFunc_addNetworkMusicButtonClickedWithPlaying:sender.selected];
    }
    
}

- (void)RerecordingAction {
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_returnButtonClicked)]) {
        [self.delegate qyFunc_returnButtonClicked];
    }
    
}

- (void)setQyParm_isChallenge:(BOOL)qyParm_isChallenge {
    _qyParm_isChallenge = qyParm_isChallenge;
    self.qyParm_rerecordingBtn.hidden = !qyParm_isChallenge;
    if (qyParm_isChallenge) {
        [self.qyParm_playBtn setImage:[UIImage imageNamed:kHMD("icon_audition_small")] forState:(UIControlStateNormal)];

        [self.qyParm_playBtn setImage:[UIImage imageNamed:kHMD("icon_suspend_small")] forState:(UIControlStateSelected)];

        [self.qyParm_playBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.centerX.equalTo(self).multipliedBy(0.5);
        }];
    }
}

@end
