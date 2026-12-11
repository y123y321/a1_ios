
#import "QYCLA_XZChallengeLCell.h"


@interface QYCLA_XZChallengeLCell ()

@property (strong, nonatomic) UIImageView *qyParm_bgContentView;

@property (strong, nonatomic) UIImageView *qyParm_leftBgView;

@property (strong, nonatomic) UIImageView *qyParm_rightBgView;

@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UILabel *qyParm_singerInfoLabel;

@property (strong, nonatomic) UILabel *qyParm_lyricsLabel;


@property (strong, nonatomic) UIButton *qyParm_delBtn;
@property (strong, nonatomic) UIButton *qyParm_waitBtn;
@property (strong, nonatomic) UILabel *qyParm_typeLabel;
@property (strong, nonatomic) UIButton *qyParm_againBtn;
@end

@implementation QYCLA_XZChallengeLCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self initUI];
    }
    return self;
}

- (void)initUI {
    MJWeakSelf;
    self.qyParm_bgContentView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_bgContentView];
    
    [self.qyParm_bgContentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(5);
        make.right.offset(-kMargin16);
        make.left.offset(kMargin16);
        make.bottom.offset(-kScaleWidth(5));
    }];
    
    self.qyParm_leftBgView = [[UIImageView alloc] init];
    self.qyParm_leftBgView.userInteractionEnabled = true;
    [self.contentView addSubview:self.qyParm_leftBgView];
    
    self.qyParm_rightBgView = [[UIImageView alloc] init];
    self.qyParm_rightBgView.userInteractionEnabled = true;
    [self.contentView addSubview:self.qyParm_rightBgView];
    
    [self.qyParm_leftBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.equalTo(self.qyParm_bgContentView);
        make.width.equalTo(self.qyParm_bgContentView).multipliedBy(0.7);
    }];
    
    [self.qyParm_rightBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_leftBgView.mas_right);
        make.top.bottom.right.equalTo(self.qyParm_bgContentView);
    }];
    
    
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.numberOfLines = 0;
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = kGlobelMediumFont(14);
    [self.qyParm_leftBgView addSubview:self.titleLabel];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_bgContentView).offset(kScaleWidth(13));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
    }];
    
    
    self.qyParm_singerInfoLabel = [[UILabel alloc] init];
    self.qyParm_singerInfoLabel.textColor = kRGBColor(0xFFFFFF, 0.7);
    self.qyParm_singerInfoLabel.font = kGlobelRegularFont(12);
    [self.qyParm_leftBgView addSubview:self.qyParm_singerInfoLabel];
    
    [self.qyParm_singerInfoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(kScaleWidth(4));
        make.left.right.equalTo(self.titleLabel);
    }];
    
    self.qyParm_lyricsLabel = [[UILabel alloc] init];
    self.qyParm_lyricsLabel.numberOfLines = 2;
    self.qyParm_lyricsLabel.textColor = [UIColor whiteColor];
    self.qyParm_lyricsLabel.font = kGlobelRegularFont(12);
    [self.qyParm_leftBgView addSubview:self.qyParm_lyricsLabel];
    
    [self.qyParm_lyricsLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_singerInfoLabel.mas_bottom).offset(kScaleWidth(5));
        make.left.equalTo(self.titleLabel);
        make.right.equalTo(self.qyParm_delBtn.mas_left).offset(kScaleWidth(5));
    }];
    
    
    self.qyParm_waitBtn.hidden = true;
    self.qyParm_typeLabel.hidden = true;
    self.qyParm_againBtn.hidden = true;
    self.qyParm_waitBtn.userInteractionEnabled = false;
}

- (void)setIndex:(NSInteger)index {
    _index = index;
    self.qyParm_leftBgView.image = [UIImage imageNamed:[NSString stringWithFormat:kHMD("challenge_left_%ld"),index%2]];

    self.qyParm_rightBgView.image = [UIImage imageNamed:[NSString stringWithFormat:kHMD("challenge_right_%ld"),index%2]];

}

- (void)setQyParm_leadModel:(QYCLA_LeadModel *)qyParm_leadModel {
    _qyParm_leadModel = qyParm_leadModel;
    
    NSString *leader_user_nickname = qyParm_leadModel.leader_user_nickname.isNotBlank ? kstrForMat(@"派对歌手：", qyParm_leadModel.leader_user_nickname) : @"待领唱歌曲";
    self.titleLabel.text = [NSString stringWithFormat:@"《%@》",qyParm_leadModel.music_name];
    
    NSString *tipStirng = [NSString stringWithFormat:@"原唱：%@  %@",qyParm_leadModel.music_original_singer,leader_user_nickname];
    self.qyParm_singerInfoLabel.text = tipStirng;
    
    NSMutableAttributedString * music_question_lyric = [[NSMutableAttributedString alloc] initWithString:qyParm_leadModel.music_question_lyric];
    music_question_lyric.yy_lineSpacing = 5;
    self.qyParm_lyricsLabel.attributedText = music_question_lyric;

    if (qyParm_leadModel.leader_status == XZLeadStatusWait_challenge || qyParm_leadModel.leader_status == XZLeadStatusWait_leader) {
        [self.qyParm_waitBtn setTitle:qyParm_leadModel.leader_status == XZLeadStatusWait_challenge ? @"待挑战" : @"待领唱" forState:(UIControlStateNormal)];
        self.qyParm_waitBtn.hidden = false;
    } else {
        self.qyParm_waitBtn.hidden = true;
    }
    
    self.qyParm_typeLabel.hidden = !qyParm_leadModel.leader_type.isNotBlank;
    self.qyParm_typeLabel.text = qyParm_leadModel.leader_type;
    
    self.qyParm_delBtn.hidden = self.qyParm_waitBtn.hidden;
    if (qyParm_leadModel.leader_status == XZLeadStatusChallenge_failed || qyParm_leadModel.leader_status == XZLeadStatusLeader_failed) {
        self.qyParm_typeLabel.textColor = kColor(0xffffff);
    } else {
        self.qyParm_typeLabel.textColor = kColor(0xffffff);
    }
    
    if (qyParm_leadModel.leader_status == XZLeadStatusLeader_check && qyParm_leadModel.leader_status != XZLeadStatusWait_leader) {
        [self.qyParm_typeLabel mas_updateConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_rightBgView);
        }];
    } else {
        [self.qyParm_typeLabel mas_updateConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_rightBgView).multipliedBy(0.8);
        }];
    }
    
    if (qyParm_leadModel.leader_status == XZLeadStatusWait_leader || qyParm_leadModel.leader_status == XZLeadStatusLeader_check || qyParm_leadModel.leader_status == XZLeadStatusWait_challenge) {
        self.qyParm_againBtn.hidden = true;
    } else {
        self.qyParm_againBtn.hidden = false;
    }
}

- (UIButton *)qyParm_waitBtn {
    if (!_qyParm_waitBtn) {
        _qyParm_waitBtn = [[UIButton alloc] init];
        [_qyParm_waitBtn setBackgroundImage:[UIImage imageNamed:kHMD("butter_wait")] forState:(UIControlStateNormal)];

        [_qyParm_waitBtn setTitle:@"待挑战" forState:(UIControlStateNormal)];
        [_qyParm_waitBtn setTitleColor:kColor(0xffffff) forState:(UIControlStateNormal)];
        _qyParm_waitBtn.titleLabel.font = kGlobelRegularFont(12);
        [self.qyParm_rightBgView addSubview:_qyParm_waitBtn];
        
        [_qyParm_waitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.qyParm_rightBgView).multipliedBy(1.1);
            make.centerY.equalTo(self.qyParm_rightBgView);
        }];
    }
    return _qyParm_waitBtn;
}

- (UIButton *)qyParm_delBtn {
    if (!_qyParm_delBtn) {
        MJWeakSelf;
        _qyParm_delBtn = [[UIButton alloc] init];
        [_qyParm_delBtn setImage:[UIImage imageNamed:kHMD("leader_del")] forState:(UIControlStateNormal)];

        [self.qyParm_leftBgView addSubview:_qyParm_delBtn];
        
        [self.qyParm_delBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            if (weakSelf.qyParm_delAction) {
                weakSelf.qyParm_delAction(weakSelf.qyParm_leadModel);
            }
        }];
        
        [_qyParm_delBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.offset(-kMargin20);
            make.bottom.offset(-kMargin16);
        }];
    }
    return _qyParm_delBtn;
}

- (UILabel *)qyParm_typeLabel {
    if (!_qyParm_typeLabel) {
        _qyParm_typeLabel = [[UILabel alloc] init];
        _qyParm_typeLabel.font = kGlobelRegularFont(12);
        _qyParm_typeLabel.numberOfLines = 0;
        [self.qyParm_rightBgView addSubview:_qyParm_typeLabel];
        
        [_qyParm_typeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.qyParm_rightBgView).multipliedBy(1.1);
            make.centerY.equalTo(self.qyParm_rightBgView).multipliedBy(0.8);
        }];
    }
    return _qyParm_typeLabel;
}

- (UIButton *)qyParm_againBtn {
    if (!_qyParm_againBtn) {
        _qyParm_againBtn = [[UIButton alloc] init];
        [_qyParm_againBtn setBackgroundImage:[UIImage imageNamed:kHMD("butter_again")] forState:(UIControlStateNormal)];

        [_qyParm_againBtn setTitle:@"再次挑战" forState:(UIControlStateNormal)];
        [_qyParm_againBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        _qyParm_againBtn.titleLabel.font = kGlobelRegularFont(12);
        [self.qyParm_rightBgView addSubview:_qyParm_againBtn];
        [_qyParm_againBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.qyParm_rightBgView).multipliedBy(1.1);
            make.top.equalTo(self.qyParm_typeLabel.mas_bottom).offset(kScaleWidth(6));
        }];
        
        MJWeakSelf;
        [_qyParm_againBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            if (weakSelf.qyParm_challengeAction) {
                weakSelf.qyParm_challengeAction(weakSelf.qyParm_leadModel);
            }
        }];
        
    }
    return _qyParm_againBtn;
}

@end
