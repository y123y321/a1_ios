
#import "QYCLA_XZBasePlayCell.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_SkillSharingHomeModel.h"

@interface QYCLA_XZBasePlayCell ()

@property (strong, nonatomic) UIImageView *qyParm_userImgView;

@property (strong, nonatomic) UILabel *qyParm_nikeNameLabel;

@property (strong, nonatomic) UILabel *qyParm_skillLabel;

@property (strong, nonatomic) UILabel *qyParm_unitLabel;

@property (strong, nonatomic) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;

@end

@implementation QYCLA_XZBasePlayCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_userImgView = [[UIImageView alloc] init];
    self.qyParm_userImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.qyParm_userImgView];
    
    self.qyParm_nikeNameLabel = [[UILabel alloc] init];
    self.qyParm_nikeNameLabel.textColor = kColor(0x2b273a);
    self.qyParm_nikeNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_nikeNameLabel];
    
    self.qyParm_skillLabel = [[UILabel alloc] init];
    self.qyParm_skillLabel.textColor = kTitleColor666;
    self.qyParm_skillLabel.font = kGlobelRegularFont(12);
    self.qyParm_skillLabel.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:self.qyParm_skillLabel];
    
    self.qyParm_unitLabel = [[UILabel alloc] init];
    self.qyParm_unitLabel.textColor = kTitleColor666;
    self.qyParm_unitLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_unitLabel];
    
    
    self.qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(70), kScaleWidth(19))];
    [self.contentView addSubview:self.qyParm_voiceView];
    



    
    float margin = kScaleWidth(15);
    CGSize imgSize = CGSizeMake(kScaleWidth(70), kScaleWidth(70));
    
    [self.qyParm_userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(margin);
        make.size.mas_equalTo(imgSize);
    }];
    
    [self.qyParm_nikeNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_userImgView).multipliedBy(0.7);
        make.left.equalTo(self.qyParm_userImgView.mas_right).offset(margin);
    }];
    
    [self.qyParm_skillLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_nikeNameLabel);
        make.right.offset(-margin);
        make.left.equalTo(self.qyParm_nikeNameLabel.mas_right).offset(5);
    }];
    
    [self.qyParm_voiceView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nikeNameLabel);
        make.top.equalTo(self.qyParm_nikeNameLabel.mas_bottom).offset(margin/2);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(70), kScaleWidth(19)));
    }];
    
    [self.qyParm_unitLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_voiceView);
        make.right.equalTo(self.qyParm_skillLabel);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_userImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
}


- (void)setQyParm_userModel:(YZESkillSharingCategoryUserModel *)qyParm_userModel {
    _qyParm_userModel = qyParm_userModel;
    
    [_qyParm_userImgView qyFunc_setImageWithUrl:qyParm_userModel.technician_cover];
    _qyParm_nikeNameLabel.text = qyParm_userModel.user_nickname;
    _qyParm_skillLabel.text = qyParm_userModel.skill_name;
    [_qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:qyParm_userModel.technician_voice_intro voiceDuration:qyParm_userModel.technician_voice_duration isPlaying:NO];
    _qyParm_unitLabel.text = [NSString stringWithFormat:@"%@%@起",qyParm_userModel.technician_coin,kCoinNameTechnician];
}

- (void)qyFunc_serarchStr:(NSString *)searchStr {
    
    if (!searchStr.isNotBlank) {
          return;
      }
    
    self.qyParm_nikeNameLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_nikeNameLabel.text substring:searchStr];
}

    


@end
