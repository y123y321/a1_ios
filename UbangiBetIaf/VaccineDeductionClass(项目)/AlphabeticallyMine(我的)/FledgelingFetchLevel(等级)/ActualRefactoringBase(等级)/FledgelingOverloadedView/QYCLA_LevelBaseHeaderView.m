
#import "QYCLA_LevelBaseHeaderView.h"
#import "QYCLA_LevelBaseModel.h"
@interface QYCLA_LevelBaseHeaderView ()

@property (nonatomic, weak) UIImageView *qyParm_containerImageView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@end

@implementation QYCLA_LevelBaseHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setData];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_containerImageView = [[UIImageView alloc] init];
    qyParm_containerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_top_container")];

    [self addSubview:qyParm_containerImageView];
    self.qyParm_containerImageView = qyParm_containerImageView;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelMediumFont(14);
    [qyParm_containerImageView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UIImageView *qyParm_currentLevelImageView = [[UIImageView alloc] init];
    [qyParm_containerImageView addSubview:qyParm_currentLevelImageView];
    self.qyParm_currentLevelImageView = qyParm_currentLevelImageView;
    
    
    QYCLA_LineProgressView *progressView = [[QYCLA_LineProgressView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(200), kScaleWidth(6))];
    [qyParm_containerImageView addSubview:progressView];
    self.progressView = progressView;
    
    UIImageView *qyParm_nextLevelImageView = [[UIImageView alloc] init];
    [qyParm_containerImageView addSubview:qyParm_nextLevelImageView];
    self.qyParm_nextLevelImageView = qyParm_nextLevelImageView;
    
    UILabel *qyParm_levelTipsLabel = [[UILabel alloc] init];
    qyParm_levelTipsLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_levelTipsLabel.textColor = kTitleColor222;
    qyParm_levelTipsLabel.font = kGlobelRegularFont(12);
    [qyParm_containerImageView addSubview:qyParm_levelTipsLabel];
    self.qyParm_levelTipsLabel = qyParm_levelTipsLabel;
    
}



- (void)qyFunc_setViewDataWithModel:(QYCLA_LevelBaseModel *)qyParm_baseModel {
    self.progressView.qyParm_progressValue = qyParm_baseModel.user_exp * 1.0 / qyParm_baseModel.next_level_exp;

    NSInteger differenceEx = qyParm_baseModel.next_level_exp - qyParm_baseModel.user_exp;
    if (differenceEx <= 0) {
        self.progressView.qyParm_progressValue = 1.0;
    }
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_baseModel.user_avatar];
    
    self.qyParm_nicknameLabel.text = qyParm_baseModel.user_nickname;

}

- (void)qyFunc_setData {
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
    self.qyParm_nicknameLabel.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerImageViewW = kScaleWidth(363);
    CGFloat containerImageViewH = kScaleWidth(190);
    CGFloat containerImageViewX = (self.width - containerImageViewW) * 0.5;
    CGFloat containerImageViewY = kScaleWidth(34);
    self.qyParm_containerImageView.frame = CGRectMake(containerImageViewX, containerImageViewY, containerImageViewW, containerImageViewH);
    
    
    CGFloat avatarImageViewW = kScaleWidth(65);
    CGFloat avatarImageViewH = kScaleWidth(65);
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;;
    CGFloat avatarImageViewY = kScaleWidth(16);
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    
    CGFloat nicknameLabelX = 0;
    CGFloat nicknameLabelY = kScaleWidth(58);
    CGFloat nicknameLabelW = containerImageViewW - nicknameLabelX * 2;
    CGFloat nicknameLabelH = kScaleWidth(16);
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    self.progressView.centerX = self.qyParm_containerImageView.centerX;
    self.progressView.top = self.qyParm_nicknameLabel.bottom + kScaleWidth(27);
    
    CGFloat currentLevelImageViewW = kLEVELICONWIDTH;
    CGFloat currentLevelImageViewH = kLEVELICONHEIGHT;
    CGFloat currentLevelImageViewX = self.progressView.left - currentLevelImageViewW - kScaleWidth(10);
    CGFloat currentLevelImageViewY = self.progressView.top + (self.progressView.height - currentLevelImageViewH) * 0.5;
    self.qyParm_currentLevelImageView.frame = CGRectMake(currentLevelImageViewX, currentLevelImageViewY, currentLevelImageViewW, currentLevelImageViewH);
    
    
    CGFloat nextLevelImageViewX = self.progressView.right + kScaleWidth(10);
    CGFloat nextLevelImageViewY = currentLevelImageViewY;
    CGFloat nextLevelImageViewW = kLEVELICONWIDTH;
    CGFloat nextLevelImageViewH = kLEVELICONHEIGHT;
    self.qyParm_nextLevelImageView.frame = CGRectMake(nextLevelImageViewX, nextLevelImageViewY, nextLevelImageViewW, nextLevelImageViewH);
    
    CGFloat levelTipsLabelX = 0;
    CGFloat levelTipsLabelY = self.progressView.bottom + kScaleWidth(26);
    CGFloat levelTipsLabelW = containerImageViewW - levelTipsLabelX * 2;
    CGFloat levelTipsLabelH = kScaleWidth(14);
    self.qyParm_levelTipsLabel.frame = CGRectMake(levelTipsLabelX, levelTipsLabelY, levelTipsLabelW, levelTipsLabelH);
    
}


@end
