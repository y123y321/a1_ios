
#import "WSkillBossListCell.h"
#import "QYCLA_CompanyCell.h"
#import "WHC_AutoLayout.h"
#import "WSkillHomeModel.h"


@interface WSkillBossListCell()


@property (nonatomic, strong) UIView *qyParm_bgView;


@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (strong, nonatomic) UIImageView *qyParm_sexImg;
//@property (strong, nonatomic) UILabel *qyParm_sexLab;


@property (strong, nonatomic) UILabel *qyParm_onlineLab;
@property (strong, nonatomic) UIView *onlineImg;

@property (strong, nonatomic) UILabel *qyParm_bottomLab;
@property (strong, nonatomic) UILabel *qyParm_brithLab;

@property (nonatomic, strong) QYCLA_GradientButton *qyParm_sayHelloBtn;


@end

@implementation WSkillBossListCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
        self.contentView.backgroundColor = [UIColor clearColor];
        self.backgroundColor = [UIColor clearColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}

- (void)setupUI {
    UIView *qyParm_bgView = [UIView new];
    qyParm_bgView.backgroundColor = kWhiteColor;
    [self.contentView addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;

//    UILabel *lab3 = [UILabel new];
//    lab3.font = kGlobelMediumFont(9);
//    lab3.textColor = [UIColor whiteColor];
//    self.qyParm_sexLab = lab3;

    self.qyParm_sexImg = [UIImageView new];
//    [qyParm_bgView addSubview:self.qyParm_sexLab];

    self.qyParm_headImg = [[QYCLA_BUserImageView alloc]init];

    self.qyParm_headImg.contentMode = UIViewContentModeScaleAspectFill;
    UILabel *qyParm_nameLab = [[UILabel alloc]init];
    [qyParm_nameLab setFont:kGlobelMediumFont(14)];
    [qyParm_nameLab setTextColor:kColor(0x181818)];
    self.qyParm_nameLab = qyParm_nameLab;
    
    
    UILabel *cateLab2 = [UILabel new];
    [cateLab2 setFont:kGlobelRegularFont(11)];
    [cateLab2 setTextColor:kColor(0x9294AB)];
    self.qyParm_bottomLab = cateLab2;

    UILabel *cateLab8 = [UILabel new];
    cateLab8.backgroundColor = kColor(0xF7EEFF);
    [cateLab8 setFont:kGlobelRegularFont(10)];
    [cateLab8 setTextColor:kColor(0xB871F9)];
    self.qyParm_brithLab = cateLab8;
    
    QYCLA_GradientButton *qyParm_sayHelloBtn = [QYCLA_GradientButton new];
    qyParm_sayHelloBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_sayHelloBtn.qyParm_gradientColorArrays = @[kColor(0x68E8FF),kColor(0x658EFF)];
    [qyParm_sayHelloBtn addTarget:self action:@selector(sayHelloClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_sayHelloBtn setTitle:@"Hi~打招呼" forState:UIControlStateNormal];
    [qyParm_sayHelloBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    [qyParm_sayHelloBtn.titleLabel setFont:kGlobelMediumFont(11)];
    self.qyParm_sayHelloBtn = qyParm_sayHelloBtn;
    
    UILabel *qyParm_coinLab23 = [UILabel newLabByColor:kColor(0x0CE469) font:kGlobelRegularFont(11)];
    qyParm_coinLab23.text = @"     在线  ";
    self.qyParm_onlineLab = qyParm_coinLab23;

    UIView *onlineImg = [[UIView alloc] init];
    onlineImg.backgroundColor = kColor(0x0CE469);
    self.onlineImg = onlineImg;
    
   
    [self.qyParm_onlineLab addSubview:onlineImg];
    [onlineImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.width.height.offset(kScaleWidth(4));
        make.left.offset(kScaleWidth(4));
    }];

    
    [qyParm_bgView addSubview:self.qyParm_headImg];
    [qyParm_bgView addSubview:self.qyParm_nameLab];
    [qyParm_bgView addSubview:self.qyParm_sayHelloBtn];
    [qyParm_bgView addSubview:self.qyParm_bottomLab];
    [qyParm_bgView addSubview:self.qyParm_onlineLab];
    [qyParm_bgView addSubview:self.qyParm_brithLab];

    
    [qyParm_bgView addSubview:self.qyParm_sexImg];
    [self.qyParm_sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(14));
        make.centerY.equalTo(qyParm_nameLab);
        make.left.equalTo(qyParm_nameLab.mas_right).offset(kScaleWidth(3));
    }];
    
    [self.qyParm_sayHelloBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(64));
        make.height.mas_equalTo(kScaleWidth(24));
        make.right.mas_equalTo(-kScaleWidth(8));
        make.bottom.equalTo(self.qyParm_headImg.mas_bottom);
    }];
    
    self.qyParm_onlineLab.whc_RightSpace(kScaleWidth(2)).whc_CenterYToView(0, self.qyParm_nameLab).whc_WidthAuto();
    [self.qyParm_onlineLab qyFunc_cornerAllCornersWithCornerRadius:(9)];

    self.qyParm_headImg.whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0).whc_Size(kScaleWidth(80), kScaleWidth(80));
    self.qyParm_nameLab.whc_LeftSpaceToView(kScaleWidth(12), self.qyParm_headImg).whc_TopSpaceEqualViewOffset(self.qyParm_headImg, 0).whc_WidthAuto().whc_Width(kScaleWidth(170)).whc_LessOrEqual();
    
    self.qyParm_bottomLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_CenterYToView(0, self.qyParm_headImg).whc_RightSpace(kScaleWidth(65+17));
    
    [qyParm_bgView whc_AutoSize:kScaleWidth(16) top:kScaleWidth(5) right:kScaleWidth(16) bottom:kScaleWidth(5)];

    self.qyParm_brithLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_Height(kScaleWidth(18)).whc_BottomSpaceEqualView(self.qyParm_headImg).whc_WidthAuto();
    
//    self.qyParm_sexLab.whc_LeftSpaceToView(8,self.qyParm_nameLab).whc_Height(15).whc_CenterYToView(0, self.qyParm_nameLab).whc_WidthAuto();
//    kCornerViewBorderRadius(self.qyParm_sexLab, 7, 0, [UIColor clearColor]);
    
    kCornerViewBorderRadius(qyParm_bgView, kScaleWidth(12), 0, UIColor.clearColor);
    kCornerViewBorderRadius(onlineImg, kScaleWidth(2), 0, UIColor.clearColor);
    kCornerViewBorderRadius(self.qyParm_brithLab, kScaleWidth(6), kScaleWidth(1), kColor(0xB871F9));
    kCornerViewBorderRadius(self.qyParm_headImg, kScaleWidth(8), 0, UIColor.clearColor);
    kCornerViewBorderRadius(self.qyParm_sayHelloBtn, kScaleWidth(12), 0, UIColor.clearColor);
    
}

-(void)setSkillModel:(WSkillTechnicianUserModel *)skillModel{
    _skillModel = skillModel;
    [self.qyParm_headImg qyFunc_setImagePlaceWithUrl:skillModel.user_avatar];
    self.qyParm_sexImg.image = kIMAGEMake([skillModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);

//    if ([skillModel.user_gender isEqualToString:kMale]) {
//        self.qyParm_sexLab.textColor = [UIColor whiteColor];
//        self.qyParm_sexLab.backgroundColor = kRGBColor(0x3EC6FF, 1);
//    }else{
//        self.qyParm_sexLab.textColor = [UIColor whiteColor];
//        self.qyParm_sexLab.backgroundColor = [kPinkColor colorWithAlphaComponent:1];
//    }
//    [self.qyParm_sexLab setText:[NSString stringWithFormat:@"    %@  ",[skillModel.user_birth qyFunc_returnAgeWithUserBirth]]];
    
    [self.qyParm_nameLab setText:skillModel.user_nickname];
    
    if (skillModel.user_intro.isNotBlank) {
        [self.qyParm_bottomLab setText:skillModel.user_intro];
    }else{
        [self.qyParm_bottomLab setText:@"这个人很懒，什么都没有留下~"];
    }
    
  
    if ([skillModel.user_online_flg isEqualToString:@"Y"]) {
        self.onlineImg.backgroundColor = kColor(0x0CE469);
        self.qyParm_onlineLab.text = @"   在线  ";
        self.qyParm_onlineLab.textColor = kColor(0x0CE469);

    }else{
        self.onlineImg.backgroundColor = kColor(0x8498C7);
        self.qyParm_onlineLab.text = @"   离线  ";
        self.qyParm_onlineLab.textColor = kColor(0x8498C7);
    }
    
    self.qyParm_brithLab.text = [NSString stringWithFormat:@"  %@  ",[skillModel.user_birth qyFunc_returnZodicWithBirthDay]];
    
    if ([skillModel.say_hi_can_flg isEqualToString:@"N"]) {
        self.qyParm_sayHelloBtn.hidden = true;
    }else{
        self.qyParm_sayHelloBtn.hidden = false;
    }
}



-(void)sayHelloClick:(UIButton *)btn{
    if (self.sayClick){
        self.sayClick();
    }
}

@end
