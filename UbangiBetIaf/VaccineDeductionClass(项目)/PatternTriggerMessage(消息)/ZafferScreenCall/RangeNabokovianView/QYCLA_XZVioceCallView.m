
#import "QYCLA_XZVioceCallView.h"

#import "QYCLA_SPButton.h"

@interface QYCLA_XZVioceCallView()




@property (assign, nonatomic) XZUserType qyParm_userType;

@property (assign, nonatomic) XZCallType qyParm_callType;

@property (strong, nonatomic) UIImageView *qyParm_userImgView;

@property (strong, nonatomic) UILabel *qyParm_nameLabel;
@property (strong, nonatomic) UILabel *qyParm_tipLabel;

@property (strong, nonatomic) UILabel *qyParm_infoLabel;

@property (strong, nonatomic) UIButton *qyParm_closeCamera;

@property (strong, nonatomic) UIButton *qyParm_answerBtn;

@property (strong, nonatomic) UIButton *qyParm_hangupBtn;


@end

@implementation QYCLA_XZVioceCallView

- (instancetype)initWithCallUserType:(XZUserType)qyParm_userType qyParm_callType:(XZCallType)qyParm_callType {
    if (self == [super init]) {
        self.qyParm_userType = qyParm_userType;
        self.qyParm_callType = qyParm_callType;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIImageView *bgimgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg_voice")]];

    [self insertSubview:bgimgView atIndex:0];
    
    [bgimgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    self.qyParm_userImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_userImgView];
    
    self.qyParm_nameLabel = [[UILabel alloc] init];
    self.qyParm_nameLabel.textColor = [UIColor whiteColor];
    self.qyParm_nameLabel.font = kGlobelRegularFont(22);
    [self addSubview:self.qyParm_nameLabel];
    
    self.qyParm_infoLabel = [[UILabel alloc] init];
    self.qyParm_infoLabel.textColor = kColor(0xacacac);
    self.qyParm_infoLabel.font = kGlobelRegularFont(16);
    [self addSubview:self.qyParm_infoLabel];
    
    NSArray *qyParm_buttons = @[];
    
    [self qyParm_tipLabel];
    self.qyParm_tipLabel.hidden = true;
    
    if (self.qyParm_userType == XZUserTypeSelf) {
        [self bottomView];
    } else {
        [self bottomView];
        self.bottomView.alpha = 0;
        [self addSubview:self.qyParm_hangupBtn];
        [self addSubview:self.qyParm_answerBtn];
        
        [self.qyParm_answerBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.offset(-(kSafeAreaBottomHeight + kScaleWidth(20)));
            make.centerX.equalTo(self).multipliedBy(1.6);
        }];
        
        
        [self.qyParm_hangupBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_answerBtn);
            make.centerX.equalTo(self).multipliedBy(0.4);
        }];
        

        
        qyParm_buttons = @[self.qyParm_hangupBtn, self.qyParm_answerBtn];
    }
    
    
    CGFloat iconWh = kScaleWidth(128);
    CGFloat contentWh = kScaleWidth(100);
    
    
    [self.qyParm_userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(iconWh, iconWh));
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).multipliedBy(0.7);
    }];
    
    [self.qyParm_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.qyParm_userImgView.mas_bottom).offset(kScaleWidth(20));
    }];
    
    [self.qyParm_infoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_nameLabel.mas_bottom).offset(kScaleWidth(16));
        make.centerX.equalTo(self.qyParm_nameLabel);
    }];
    
    [self.qyParm_userImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
    MJWeakSelf;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        }];
    });
}


- (void)setQyParm_userModel:(QYCLA_UserModel *)qyParm_userModel {
    _qyParm_userModel = qyParm_userModel;
    [self.qyParm_userImgView qyFunc_setImageWithUrl:qyParm_userModel.user_avatar];
    self.qyParm_nameLabel.text = qyParm_userModel.user_nickname;
    self.qyParm_infoLabel.text = [self retuenTypeTextInfo];
}

- (NSString *)retuenTypeTextInfo {
    
    if (self.qyParm_userType == XZUserTypeSelf && self.qyParm_callType == XZCallTypeSpeedDating) {
        return @"这是匹配到的缘分美女";
    } else if (self.qyParm_userType == XZUserTypeOther && self.qyParm_callType == XZCallTypeSpeedDating) {
        return @"这是匹配到的缘分帅哥";
    } else if (self.qyParm_userType == XZUserTypeSelf && self.qyParm_callType == XZCallTypePersonal) {
        return @"等待对方接受邀请...";
    } else if (self.qyParm_userType == XZUserTypeOther && self.qyParm_callType == XZCallTypePersonal) {
        return @"邀请你进行语音通话...";
    }
    return @"";




}


- (UIButton *)qyParm_answerBtn {
    if (!_qyParm_answerBtn) {
        QYCLA_SPButton *btn = [[QYCLA_SPButton alloc] init];
        btn.imagePosition = SPButtonImagePositionTop;
        btn.imageTitleSpace = kScaleWidth(20);
        [btn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  sender) {
            [QYCLA_MGJRouter openURL:qyParm_XZVideoAnswering];
        }];
        [btn setImage:[UIImage imageNamed:kHMD("voiceicon_answer")] forState:(UIControlStateNormal)];

        [btn setTitle:@"接听" forState:(UIControlStateNormal)];
        [btn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        btn.titleLabel.font = kGlobelRegularFont(12);
        _qyParm_answerBtn = btn;
    }
    return _qyParm_answerBtn;
}

- (UIButton *)qyParm_hangupBtn {
    if (!_qyParm_hangupBtn) {
        QYCLA_SPButton *btn = [[QYCLA_SPButton alloc] init];
        btn.imagePosition = SPButtonImagePositionTop;
        btn.imageTitleSpace = kScaleWidth(20);
        [btn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  sender) {
            [QYCLA_MGJRouter openURL:qyParm_XZVideoHangup];
        }];
        [btn setImage:[UIImage imageNamed:kHMD("icon_code")] forState:(UIControlStateNormal)];

        [btn setTitle:@"拒绝" forState:(UIControlStateNormal)];
        [btn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        btn.titleLabel.font = kGlobelRegularFont(12);
        _qyParm_hangupBtn = btn;
    }
    return _qyParm_hangupBtn;
}



- (QYCLA_XZBottomVideoView *)bottomView {
    if (!_bottomView) {
        _bottomView = [[QYCLA_XZBottomVideoView alloc] init];
        [self addSubview:_bottomView];
        [_bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.left.right.equalTo(self);
            make.height.offset(kSafeAreaBottomHeight + kScaleWidth(100));
        }];
    }
    return _bottomView;
}


- (UILabel *)qyParm_timeLabel {
    if (!_qyParm_timeLabel) {
        _qyParm_timeLabel = [[UILabel alloc] init];
        _qyParm_timeLabel.text = @"正在连接中···";
        _qyParm_timeLabel.font = kGlobelRegularFont(16);
        _qyParm_timeLabel.textColor = [UIColor whiteColor];
        [self addSubview:_qyParm_timeLabel];
        
        [_qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.equalTo(self.qyParm_nameLabel.mas_bottom).offset(kMargin16);
        }];
    }
    return _qyParm_timeLabel;
}

- (UILabel *)qyParm_tipLabel {
    if (!_qyParm_tipLabel) {
        _qyParm_tipLabel = [[UILabel alloc] init];
        _qyParm_tipLabel.text = @"为了维护良好的绿色交友平台，严禁挑逗、性暗示";
        _qyParm_tipLabel.font = kGlobelRegularFont(12);
        _qyParm_tipLabel.textColor = kTitleColor999;
        _qyParm_tipLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_tipLabel.backgroundColor = kRGBColor(0x000000, 0.1);
        [self addSubview:_qyParm_tipLabel];
        
        [_qyParm_tipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.offset(kNavigationBarHeight + kScaleWidth(25));
            make.height.offset(kScaleWidth(32));
        }];
        
        kCornerViewBorderRadius(_qyParm_tipLabel, 6, 0, [UIColor clearColor]);
    }
    return _qyParm_tipLabel;
}

- (void)setContentingTime:(NSString *)time {
    self.qyParm_infoLabel.hidden = true;
    self.qyParm_tipLabel.hidden = false;
    self.qyParm_timeLabel.text = time;
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        [UIView animateWithDuration:0.3 animations:^{
            [self.qyParm_tipLabel mas_updateConstraints:^(MASConstraintMaker *make) {
                make.width.offset(kScaleWidth(296));
            }];
            
            [self layoutIfNeeded];
        }];
        
        if (_qyParm_answerBtn == nil) return;
        [UIView animateWithDuration:0.5 animations:^{
            
            [self.qyParm_answerBtn mas_updateConstraints:^(MASConstraintMaker *make) {
                make.bottom.offset(kScaleWidth(100));
            }];
            
            
            [self layoutIfNeeded];
            
        } completion:^(BOOL finished) {
            [UIView animateWithDuration:0.3 animations:^{
                self.bottomView.alpha = 1;
            }];
        }];
    });
}

@end
