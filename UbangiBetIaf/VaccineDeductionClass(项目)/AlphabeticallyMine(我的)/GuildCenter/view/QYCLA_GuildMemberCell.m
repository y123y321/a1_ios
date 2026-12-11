
#import "QYCLA_GuildMemberCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildBaseModel.h"


@interface QYCLA_GuildMemberCell()

@property(nonatomic, weak) UIImageView *qyParm_sexImg;
@property(nonatomic, weak) UIImageView *qyParm_mgrImg;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UILabel *qyParm_idLabel;
@property (nonatomic, weak) UIImageView *qyParm_redpactetIcon;
@property (nonatomic, weak) UIButton *setBtn;
@property (nonatomic, weak) UIButton *editBtn;
@property (nonatomic, weak) UIButton *manageBtn;

@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UIButton *agreeBtn;
@property (nonatomic, weak) UIButton *dissagreeBtn;

@end

@implementation QYCLA_GuildMemberCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_GuildMemberCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("QYCLA_GuildMemberCell")];

    
    if (!cell) {
        cell = [[QYCLA_GuildMemberCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:kHMD("QYCLA_GuildMemberCell")];

    }
    return cell;
}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle =UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self qyFunc_setUpCell];
    }
    return self;
}


- (void)qyFunc_setUpCell {
    UIView *bgaconView = [UIView new];
    bgaconView.layer.cornerRadius = kScaleWidth(8);
    bgaconView.layer.backgroundColor = kWhiteColor.CGColor;
    bgaconView.layer.shadowOffset = CGSizeMake(0,0);
    bgaconView.layer.shadowOpacity = 1;
    bgaconView.layer.shadowRadius = 4;
    bgaconView.layer.shadowColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:0.02].CGColor;
    [self.contentView addSubview:bgaconView];
    bgaconView.whc_Size(kScaleWidth(343), kScaleWidth(80)).whc_Center(0, 0);
    [self.contentView sendSubviewToBack:bgaconView];


    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    [self.contentView  addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    

    
    UIImageView *sexImg = [UIImageView new];
    self.qyParm_sexImg = sexImg;
//    [self.contentView addSubview:self.qyParm_sexImg];

    UIImageView *mgrImg = [UIImageView qyFunc_markImageByName:@"guild_mgr_icon"];
    self.qyParm_mgrImg = mgrImg;
//    [self.contentView addSubview:self.qyParm_mgrImg];
    mgrImg.hidden = true;
    
    
    UILabel *qyParm_mainLabel = [[UILabel alloc] init];
    qyParm_mainLabel.textColor = kWhiteColor;
    qyParm_mainLabel.font = kGlobelMediumFont(8.5);;
    qyParm_mainLabel.text = @"公会长";
    qyParm_mainLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_mainLabel.backgroundColor = kColor(0xFFC100);
    qyParm_mainLabel.hidden = true;
//    [self.contentView addSubview:qyParm_mainLabel];
    self.qyParm_mainLabel = qyParm_mainLabel;
    
    UIImageView *qyParm_redpactetIcon = [[UIImageView alloc] init];
    qyParm_redpactetIcon.image = [UIImage imageNamed:@"red_packet_list_icon"];
    self.qyParm_redpactetIcon = qyParm_redpactetIcon;
    
    UIStackView *infoStack = [[UIStackView alloc] initWithArrangedSubviews:@[sexImg, mgrImg, qyParm_mainLabel, qyParm_redpactetIcon]];
    infoStack.alignment = UIStackViewAlignmentCenter;
    infoStack.spacing = 4;
    [self.contentView addSubview:infoStack];
    
    UILabel *qyParm_idLabel = [[UILabel alloc] init];
    qyParm_idLabel.textColor = kTitleColor999;
    qyParm_idLabel.font = kGlobelRegularFont(12);
    [self.contentView  addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;

    UIButton *but12 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"设为管理"];
    [but12 setTitle:@"取消管理" forState:UIControlStateSelected];
    [but12 setTitleColor:kThemeColor forState:UIControlStateSelected];
    [but12 setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kColor(0xC063EE);
        corner.radius = QQRadiusMakeSame(kScaleWidth(14));
    } size:CGSizeMake(kScaleWidth(76),kScaleWidth(28))] forState:UIControlStateNormal];
    [but12 setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kColor(0xffffff);
        corner.radius = QQRadiusMakeSame(kScaleWidth(14));
        corner.borderColor = kThemeColor;
        corner.borderWidth = 1;
    } size:CGSizeMake(kScaleWidth(76),kScaleWidth(28))] forState:UIControlStateSelected];

    [self.contentView addSubview:but12];
//    but12.layer.cornerRadius = kScaleWidth(14);
//    but12.layer.borderColor = kThemeColor.CGColor;
    self.setBtn = but12;
    but12.hidden = true;

    
    UIButton *but1 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"移除"];
    but1.backgroundColor = kThemeColor;
    [self.contentView addSubview:but1];
    but1.layer.cornerRadius = kScaleWidth(14);
    but1.layer.borderColor = kThemeColor.CGColor;
    self.editBtn = but1;
    but1.hidden = true;
    
    UILabel *timeLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    self.qyParm_timeLabel = timeLab;
    [self.contentView addSubview:timeLab];
    
    
    UIButton *but11 = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(11) title:@"拒绝"];
    [self.contentView addSubview:but11];
    but11.layer.cornerRadius = kScaleWidth(14);
    but11.layer.borderWidth = 1;
    but11.layer.borderColor = kThemeColor.CGColor;
    self.dissagreeBtn = but11;
    UIButton *but112 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"通过"];
    but112.backgroundColor = kThemeColor;
    [self.contentView addSubview:but112];
    but112.layer.cornerRadius = kScaleWidth(14);
    self.agreeBtn = but112;
    
    UIButton *manageBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"管理"];
    [manageBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kColor(0x816EFE);
        graColor.toColor = kColor(0x57A9FF);
        graColor.type = QQGradualChangeTypeLeftToRight;
    } size:CGSizeMake(kScaleWidth(54), kScaleWidth(34)) cornerRadius:QQRadiusZero] forState:UIControlStateNormal];
    [manageBtn addTarget:self action:@selector(touchManage) forControlEvents:UIControlEventTouchUpInside];
    manageBtn.layer.cornerRadius = kScaleWidth(8);
    manageBtn.layer.masksToBounds = YES;
    manageBtn.hidden = YES;
    [self.contentView addSubview:manageBtn];
    self.manageBtn = manageBtn;

    but112.hidden = true;
    but11.hidden = true;

    qyParm_avatarImageView.whc_SizeWH(kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(32));
    qyParm_nicknameLabel.whc_TopSpaceEqualViewOffset(qyParm_avatarImageView, 2).whc_LeftSpaceToView(kScaleWidth(8), qyParm_avatarImageView).whc_WidthAuto().whc_Width(kScaleWidth(85)).whc_LessOrEqual();
    timeLab.whc_CenterY(0).whc_RightSpace(kScaleWidth(32));
//    self.qyParm_sexImg.whc_LeftSpaceToView(1, self.qyParm_nicknameLabel).whc_Size(kScaleWidth(13), kScaleWidth(13)).whc_CenterYToView(0, self.qyParm_nicknameLabel);
//    mgrImg.whc_LeftSpaceToView(1, self.qyParm_sexImg).whc_SizeEqualView(self.qyParm_sexImg).whc_CenterYToView(0, self.qyParm_sexImg);
    
    qyParm_idLabel.whc_LeftSpaceEqualView(qyParm_nicknameLabel).whc_BottomSpaceEqualViewOffset(qyParm_avatarImageView, 3);
//    qyParm_mainLabel.whc_Size(kScaleWidth(34), kScaleWidth(12)).whc_CenterYToView(0, self.qyParm_sexImg).whc_LeftSpaceToView(4, self.qyParm_sexImg);
    but1.whc_Size(kScaleWidth(65), kScaleWidth(28)).whc_CenterY(0).whc_RightSpace(kMargin16*1.5);
    but12.whc_Size(kScaleWidth(76), kScaleWidth(28)).whc_CenterYToView(0, but1).whc_RightSpaceToView(kScaleWidth(8), but1);
    
    [but1 addTarget:self action:@selector(touchDelete) forControlEvents:UIControlEventTouchUpInside];
    [but12 addTarget:self action:@selector(touchSetMgr) forControlEvents:UIControlEventTouchUpInside];
    
    
    but112.tag = 1;
    [but112 addTarget:self action:@selector(touchAgree:) forControlEvents:UIControlEventTouchUpInside];
    [but11 addTarget:self action:@selector(touchAgree:) forControlEvents:UIControlEventTouchUpInside];
    
    but112.whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_RightSpace(kMargin16*2).whc_CenterY(0);
    but11.whc_SizeEqualView(but112).whc_RightSpaceToView(8, but112).whc_CenterY(0);
    
    [infoStack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_nicknameLabel);
        make.left.equalTo(self.qyParm_nicknameLabel.mas_right).offset(1);
    }];
    
    [self.qyParm_sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(13), kScaleWidth(13)));
    }];
    
    [mgrImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.equalTo(self.qyParm_sexImg);
    }];
    
    [qyParm_mainLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(34), kScaleWidth(12)));
    }];
    
    [manageBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(54), kScaleWidth(34)));
        make.centerY.offset(0);
        make.right.offset(-kScaleWidth(33));
    }];
}

- (void)setIsEdit:(BOOL)isEdit{
    _isEdit = isEdit;
    if (self.qyParm_mainLabel.hidden) {
        self.editBtn.hidden = self.setBtn.hidden = !isEdit;
    }else{
        self.editBtn.hidden = self.setBtn.hidden = true;
    }
}

- (void)setEnableManage:(BOOL)enableManage{
    _enableManage = enableManage;
    if (self.qyParm_mainLabel.hidden) {
        self.manageBtn.hidden = !enableManage;
    }else{
        self.manageBtn.hidden = true;
    }
}

- (void)touchAgree:(UIButton *)sender {
    if (self.clickAgree) {
        self.clickAgree(sender.tag == 1);
    }
}

- (void)touchDelete {
    if (self.deleteMember) {
        self.deleteMember();
    }
}

- (void)touchSetMgr {
    if (self.setMemberMgr) {
        self.setMemberMgr();
    }
}

- (void)touchManage {
    if (self.clickManage) {
        self.clickManage();
    }
}

- (void)cellsetDataModel:(Organization_user_list *)model{
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_nicknameLabel.text = model.user_nickname;
    self.qyParm_sexImg.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);
    self.qyParm_idLabel.text = kstrForMat(@"ID：", model.user_number);

    
    if (model.exit_organization_log_create_time.isNotBlank) {
        self.qyParm_timeLabel.text = [model.exit_organization_log_create_time qyFunc_returnDateFromTimeStampByNaming];
    }
    self.editBtn.hidden = self.setBtn.hidden = self.agreeBtn.hidden = self.dissagreeBtn.hidden = true;

    self.qyParm_redpactetIcon.hidden = ![model.organization_red_envelope_flag isEqualToString:@"Y"];
    self.enableManage = [model.enable_admin isEqualToString:@"Y"];
    
    self.qyParm_mgrImg.hidden = true;
    self.setBtn.selected = false;
    if (self.qyParm_mainLabel.hidden) {
        if([model.user_role isEqualToString:@"100"]){
            self.qyParm_mgrImg.hidden = false;
            self.setBtn.selected = true;
        }
    }

    
    if (model.status.isNotBlank) {
        if ([model.status isEqualToString:kHMD("checking")]) {

            self.agreeBtn.hidden = self.dissagreeBtn.hidden = false;
        }else{
            self.agreeBtn.hidden = self.dissagreeBtn.hidden = true;
            self.editBtn.hidden = false;
            self.editBtn.enabled = false;
            self.editBtn.alpha = 0.5;
            if ([model.status isEqualToString:kHMD("not_pass")]){

                [self.editBtn setTitle:@"已拒绝" forState:UIControlStateNormal];
                
                self.editBtn.backgroundColor = kWhiteColor;
                self.editBtn.layer.borderWidth = 1;

                [self.editBtn setTitleColor:kThemeColor forState:UIControlStateNormal];
            }else if ([model.status isEqualToString:kHMD("pass")]){

                [self.editBtn setTitle:@"已通过" forState:UIControlStateNormal];
                
                self.editBtn.backgroundColor = kThemeColor;
                self.editBtn.layer.borderWidth = 0;
                [self.editBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];

            }else if ([model.status isEqualToString:kHMD("invalid")]){

                [self.editBtn setTitle:@"已失效" forState:UIControlStateNormal];

                self.editBtn.backgroundColor = kTitleColor666;
                self.editBtn.layer.borderWidth = 0;
                [self.editBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
            }
        }
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    [self.qyParm_mainLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];

}
@end
 
