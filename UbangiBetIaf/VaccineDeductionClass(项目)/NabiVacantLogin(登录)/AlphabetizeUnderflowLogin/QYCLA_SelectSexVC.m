
#import "QYCLA_SelectSexVC.h"
#import "QYCLA_CZHDatePickerView.h"

#import "QYCLA_CommonRequestManager.h"
#import "QYCLA_BindPhoneController.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_SelectSexVC ()

@property (strong, nonatomic) UITextField *qyParm_birthField;
@property (strong, nonatomic) UILabel *birthLab;

@property (strong, nonatomic) UIView *qyParm_womanView;
@property (strong, nonatomic) UIView *qyParm_manView;


@property (nonatomic, copy) NSString *qyParm_constellation;
@property (nonatomic, copy) NSString *qyParm_avatarUrl;

@property (strong, nonatomic) UIButton *qyParm_sumbitBtn;

@property (nonatomic, copy) NSString * seleteSex;

@end

@implementation QYCLA_SelectSexVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.seleteSex = @"";

    [self checkSumbit];
    
}

- (void)setupUI {
    
    [super setupUI];
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_top_bg"]];
    img.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.height.offset(kScaleWidth(220));
    }];

    UILabel *loginLab = [[UILabel alloc] init];
    loginLab.text = @"完善资料";
    loginLab.textColor = kColor(0x181818);
    loginLab.font = kGlobelMediumFont(24);
    [self.view addSubview:loginLab];
    [loginLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.height.offset(kScaleWidth(30));
        make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(kScaleWidth(14));
    }];
    
    
    
    UILabel *qyParm_titleLab = [[UILabel alloc] init];
    qyParm_titleLab.text = @"选择你的性别";
    qyParm_titleLab.font = kGlobelMediumFont(16);
    qyParm_titleLab.textColor = kColor(0x181818);
    [self.view addSubview:qyParm_titleLab];
    
    UILabel *qyParm_tipLab = [[UILabel alloc] init];
    qyParm_tipLab.text = @"（注册后性别不能修改）";
    qyParm_tipLab.font = kGlobelRegularFont(14);
    qyParm_tipLab.textColor = kColor(0x656671);
    qyParm_tipLab.textAlignment = NSTextAlignmentLeft;
    [self.view addSubview:qyParm_tipLab];
    
    [qyParm_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(loginLab);
        make.top.equalTo(loginLab).offset(kScaleWidth(56));
    }];
    
    [qyParm_tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_titleLab);
        make.left.equalTo(qyParm_titleLab.mas_right).offset(kScaleWidth(2));
    }];
    
    
    
    UIView *menView = [[UIView alloc] init];
    menView.backgroundColor = kWhiteColor;
    [self.view addSubview:menView];
    self.qyParm_manView = menView;

    kCornerViewBorderRadius(menView, kScaleWidth(8), kScaleWidth(1), kRGBColor(0x68A0FF, 0.3));
    
    kWeakSelf
    [menView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        weakSelf.qyParm_womanView.layer.borderColor = kRGBColor(0x68A0FF, 0.3).CGColor;
        
        if ([weakSelf.seleteSex isEqualToString:@"boy"]) {
            weakSelf.seleteSex  = @"";
            weakSelf.qyParm_manView.layer.borderColor = kRGBColor(0x68A0FF, 0.3).CGColor;
        }else if ([weakSelf.seleteSex isEqualToString:@"girl"]){
            weakSelf.seleteSex  = @"boy";
            weakSelf.qyParm_manView.layer.borderColor = kRGBColor(0x68A0FF, 1).CGColor;
        }else{
            weakSelf.seleteSex  = @"boy";
            weakSelf.qyParm_manView.layer.borderColor = kRGBColor(0x68A0FF, 1).CGColor;
        }
        [self checkSumbit];
        
    }]];
    
    [menView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_titleLab);
        make.top.equalTo(qyParm_titleLab.mas_bottom).offset(kScaleWidth(16));
        make.width.offset(kScaleWidth(112));
        make.height.offset(kScaleWidth(140));
    }];
    
    UIImageView *menImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_men"]];
    [menView addSubview:menImg];
    [menImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.top.offset(kScaleWidth(16));
        make.width.height.offset(kScaleWidth(80));
    }];
    
    UIImageView *menIconImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_men_icon"]];
    [menView addSubview:menIconImg];
    [menIconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(-kScaleWidth(14));
        make.top.equalTo(menImg.mas_bottom).offset(kScaleWidth(8));
        make.width.height.offset(kScaleWidth(20));
    }];
    UILabel *menLab = [[UILabel alloc] init];
    menLab.text = @"男生";
    menLab.font = kGlobelRegularFont(14);
    menLab.textColor = kColor(0x000000);
    [menView addSubview:menLab];
    [menLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(menIconImg);
        make.centerX.offset(kScaleWidth(14));
    }];
    
    
    UIView *womenView = [[UIView alloc] init];
    womenView.backgroundColor = kWhiteColor;
    [self.view addSubview:womenView];
    kCornerViewBorderRadius(womenView, kScaleWidth(8), kScaleWidth(1), kRGBColor(0x68A0FF, 0.3));
    [womenView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        weakSelf.qyParm_manView.layer.borderColor = kRGBColor(0x68A0FF, 0.3).CGColor;
        if ([weakSelf.seleteSex isEqualToString:@"girl"]) {
            weakSelf.seleteSex  = @"";
            weakSelf.qyParm_womanView.layer.borderColor = kRGBColor(0x68A0FF, 0.3).CGColor;
        }else if ([weakSelf.seleteSex isEqualToString:@"boy"]){
            weakSelf.seleteSex  = @"girl";
            weakSelf.qyParm_womanView.layer.borderColor = kRGBColor(0x68A0FF, 1).CGColor;
        }else{
            weakSelf.seleteSex  = @"girl";
            weakSelf.qyParm_womanView.layer.borderColor = kRGBColor(0x68A0FF, 1).CGColor;
        }
        
        [self checkSumbit];
    }]];
    self.qyParm_womanView = womenView;
    
    [womenView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(menView.mas_right).offset(kScaleWidth(48));
        make.top.equalTo(menView);
        make.width.offset(kScaleWidth(112));
        make.height.offset(kScaleWidth(140));
    }];
    
    UIImageView *womenImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_women"]];
    [womenView addSubview:womenImg];
    [womenImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.top.offset(kScaleWidth(16));
        make.width.height.offset(kScaleWidth(80));
    }];
    
    UIImageView *womenIconImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_women_icon"]];
    [womenView addSubview:womenIconImg];
    [womenIconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(-kScaleWidth(14));
        make.top.equalTo(womenImg.mas_bottom).offset(kScaleWidth(8));
        make.width.height.offset(kScaleWidth(20));
    }];
    
    UILabel *womenLab = [[UILabel alloc] init];
    womenLab.text = @"女生";
    womenLab.font = kGlobelRegularFont(14);
    womenLab.textColor = kColor(0x000000);
    [womenView addSubview:womenLab];
    [womenLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(womenIconImg);
        make.centerX.offset(kScaleWidth(14));
    }];
    


 
    
    UILabel *titleLab1 = [[UILabel alloc] init];
    titleLab1.text = @"出生日期";
    titleLab1.font = kGlobelMediumFont(16);
    titleLab1.textColor = kColor(0x181818);
    [self.view addSubview:titleLab1];
    
    titleLab1.whc_LeftSpaceEqualView(menView).whc_TopSpaceToView(kScaleWidth(33), menView);

    
    UITextField *qyParm_birthField = [[UITextField alloc] init];
    qyParm_birthField.text = @"";
    qyParm_birthField.textColor = kTitleColor222;
    qyParm_birthField.font = kGlobelMediumFont(16);
    qyParm_birthField.backgroundColor = kWhiteColor;
    qyParm_birthField.leftViewMode = UITextFieldViewModeAlways;
    qyParm_birthField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(24), 30)];
    qyParm_birthField.layer.cornerRadius = kScaleWidth(24);
    
    [qyParm_birthField addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf seltedBirth];
    }]];
    [self.view addSubview:qyParm_birthField];
    self.qyParm_birthField = qyParm_birthField;
    
    [qyParm_birthField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLab1.mas_bottom).offset(kScaleWidth(16));
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
    }];
    
    self.birthLab = [[UILabel alloc] init];
    self.birthLab.text = @"选择您的生日";
    self.birthLab.font = kGlobelRegularFont(16);
    self.birthLab.textColor = kColor(0x9294AB);
    [qyParm_birthField addSubview:self.birthLab];
    [self.birthLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(qyParm_birthField);
    }];
    
    
    QYCLA_GradientButton *btn = [[QYCLA_GradientButton alloc] init];
    [btn addTarget:self action:@selector(sumbit) forControlEvents:(UIControlEventTouchUpInside)];
    [btn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
    [btn setTitle:@"开始聊天吧" forState:(UIControlStateNormal)];
    btn.titleLabel.font = kGlobelMediumFont(14);
    btn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    btn.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    [self.view addSubview:btn];
    
    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-(kSafeAreaBottomHeight + kScaleWidth(35)));
        make.centerX.equalTo(self.view);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(310), kScaleWidth(48)));
    }];
    
    kCornerViewBorderRadius(btn, kScaleWidth(24), 0, UIColor.clearColor);
    
    self.qyParm_sumbitBtn = btn;
    
    
    
}

- (void)seltedBirth {
    
    kWeakObj(self);
    [QYCLA_CZHDatePickerView sharePickerViewWithCurrentDate:[QYCLA_UserDefaults qyFunc_getUserModel].user_birth DateBlock:^(NSString *dateString, NSString *zodiac) {
        kStrongObj(self);
        self.qyParm_birthField.text = dateString;
        self.qyParm_constellation = zodiac;
        self.birthLab.hidden = true;
        [self checkSumbit];
    }];
    
}


- (void)sumbit {
    
    if ([NSString isBlankString:self.seleteSex]) {
        [Toast showTipsViewWithString:@"忘记选择你的性别了哦"];
        return;
    }
    
    if (self.qyParm_birthField.text.length <= 0) {
        [Toast showTipsViewWithString:@"填写一下生日吧"];
        return;
    }
    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    
    if ([self.seleteSex isEqualToString:@"girl"]) {
        qyParm_dict[kHMD("user_gender")] = kFemale;
    }else{
        qyParm_dict[kHMD("user_gender")] = kMale;
    }
    qyParm_dict[kHMD("user_birth")] = self.qyParm_birthField.text;
    qyParm_dict[@"user_constellation"] = self.qyParm_constellation;
    qyParm_dict[@"user_avatar"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_avatar;


    NSLog(@"%@",qyParm_dict.yy_modelDescription);
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:qyParm_dict qySucHandler:^{
        [self qyFunc_checkPhone];
    }];
}

- (void)checkSumbit {
    
    if ([NSString isBlankString:self.seleteSex] && self.qyParm_birthField.text.length <= 0) {
        self.qyParm_sumbitBtn.alpha = 0.8;
    } else {
        self.qyParm_sumbitBtn.alpha = 1;
    }
    
}

- (void)qyFunc_checkPhone {
    QYCLA_UserModel *userModle = [QYCLA_UserDefaults qyFunc_getUserModel];
    if (![userModle.technician_show_flg isEqualToString:@"N"] ) {
        if (!userModle.user_phone.isNotBlank || [userModle.user_phone isEqualToString:@"0"]) {
            QYCLA_BindPhoneController *bind = [[QYCLA_BindPhoneController alloc] init];
            bind.qyParm_isFromRegist = YES;
            [self.navigationController pushViewController:bind animated:YES];
            return;
        }
    }
    [self qyFunc_jump];
}

- (void)qyFunc_jump {
    [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];
}

@end
