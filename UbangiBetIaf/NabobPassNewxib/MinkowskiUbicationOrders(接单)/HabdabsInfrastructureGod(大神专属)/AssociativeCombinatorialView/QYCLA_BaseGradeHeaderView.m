
#import "QYCLA_BaseGradeHeaderView.h"
#import "QYCLA_GradientProgressView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_LevelBaseModel.h"


@interface QYCLA_BaseGradeHeaderView ()

@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;

@property (strong, nonatomic) UIImageView *leftImgView;
@property (strong, nonatomic) UIImageView *rightImgView;
@property (strong, nonatomic) UILabel *tipLab;
@property (strong, nonatomic) QYCLA_GradientProgressView *progressView;




@end

@implementation QYCLA_BaseGradeHeaderView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(240));
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView];
    
    CGFloat wh = kScaleWidth(100);
    _iconImgV = [[UIImageView alloc] init];
    _iconImgV.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:_iconImgV];
    
    
    _nameLab = [UILabel new];
    _nameLab.textColor = kTitleColor222;
    _nameLab.font = kGlobelMediumFont(14);
    [bgCtView addSubview:_nameLab];
    
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_iconImgV.mas_bottom).offset(-kScaleWidth(50));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(144));
    }];
    
    [_iconImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(_iconImgV);
        make.top.equalTo(_iconImgV.mas_bottom).offset(kScaleWidth(8));
    }];
    
    
    self.progressView = [[QYCLA_GradientProgressView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(195), kScaleWidth(8))];
    [self addSubview:self.progressView];
    
    [self.progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(_iconImgV);
        make.top.equalTo(_nameLab.mas_bottom).offset(kScaleWidth(18));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(195), kScaleWidth(8)));
    }];
    
    
    self.leftImgView = [[UIImageView alloc] init];
    [self addSubview:self.leftImgView];
    [self.leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.progressView.mas_left).offset(kScaleWidth(-5));
        make.centerY.equalTo(self.progressView);
    }];
    
    self.rightImgView = [[UIImageView alloc] init];
    [self addSubview:self.rightImgView];
    [self.rightImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.progressView.mas_right).offset(kScaleWidth(5));
        make.centerY.equalTo(self.progressView);
    }];
    
    
    self.tipLab = [[UILabel alloc] init];
    self.tipLab.textColor = kTitleColor222;
    self.tipLab.font = kGlobelRegularFont(10);
    
    [self addSubview:self.tipLab];
    
    [self.tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.progressView.mas_bottom).offset(kScaleWidth(10));
    }];
    
    [_iconImgV qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(50)];
    [bgCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    
//    UIButton *iconBtn = [[UIButton alloc] init];
//    [iconBtn setImage:kIMAGEMake(kHMD("icon_state")) forState:(UIControlStateNormal)];
//
//    MJWeakSelf;
//    [iconBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
//        [weakSelf showRule];
//    }];
//    [bgCtView addSubview:iconBtn];
    
//    [iconBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.top.offset(kScaleWidth(8));
//        make.right.offset(-kScaleWidth(8));
//        make.width.height.offset(kScaleWidth(12));
//    }];
//
//
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [iconBtn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
//    });
    
}

- (void)showRule {
    
    if (_cilkAction) {
        _cilkAction();
    }
    
}

- (void)setModel:(XZTechnicianUserLevelModel *)model {
    _model = model;
    
    [_iconImgV qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar completion:nil];
    _nameLab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    
    
    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:@"距离升级还差"];
    baseString.yy_font = kGlobelRegularFont(10);
    baseString.yy_color = kTitleColor999;
    
    self.leftImgView.image = [UIImage imageNamed:[model.technician_user_level qyFunc_returnSkillLevelImageName]];
    
    NSInteger myLevel = model.technician_user_level.intValue;
    NSInteger level_level = model.technician_level_level.intValue;
    NSInteger nexLevel = model.technician_user_level.intValue;
    
    if (myLevel >= level_level) {
        nexLevel+=1;
        self.tipLab.hidden = true;
    } else if (myLevel < level_level) {
        nexLevel = level_level;
    }
    
    if (nexLevel > self.data.count) {
        nexLevel = self.data.count;
    }
    
    self.rightImgView.image = [UIImage imageNamed:[@(nexLevel).stringValue qyFunc_returnSkillLevelImageName]];
    
    NSInteger ce = self.data[nexLevel-1].technician_level_exp.intValue-model.technician_user_exp.intValue;
    
    float maxCount = self.data[nexLevel-1].technician_level_exp.floatValue + model.technician_user_exp.floatValue;
    
    float fix = (float)(model.technician_user_exp.floatValue/maxCount);
    if(isnan(fix)) fix = 0;
    
    self.progressView.progress = fix;
    
    if (ce <= 0) {
        ce = 0;
    }
  
    
    NSMutableAttributedString *baseString1 = [[NSMutableAttributedString alloc] initWithString:@(ce).stringValue];
    baseString1.yy_font = kGlobelRegularFont(10);
    baseString1.yy_color= kColor(0x54A0FF);
    [baseString appendAttributedString:baseString1];
    self.tipLab.attributedText = baseString;
   
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_LevelBaseModel *)levelModel type:(XZGradeLevelType)type {
    
    [self.leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT));
    }];
    
    [self.rightImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.equalTo(self.leftImgView);
    }];
    
    
    float fix = levelModel.user_exp * 1.0 / levelModel.next_level_exp;
    if(isnan(fix)) fix = 0;
    
    self.progressView.progress = fix;
    NSInteger differenceEx1 = levelModel.next_level_exp - levelModel.user_exp;
    if (differenceEx1 <= 0) {
        self.progressView.progress = 1.0;
    }
    
    self.progressView.ffPF_bgProgressColor = type == XZGradeLevelTypeCharm ? kRGBColor(0xFF71B4, 0.1) : kRGBColor(0xFFCE37, 0.1);
    self.progressView.ffPF_colorArr = type == XZGradeLevelTypeCharm ? @[(id)kPinkColor.CGColor,(id)kPinkColor.CGColor] : @[(id)kRGBColor(0xFFCE37, 1).CGColor,(id)kRGBColor(0xFFCE37, 1).CGColor];

   
    
    [self.iconImgV qyFunc_setImageWithUrl:levelModel.user_avatar];
    self.nameLab.text = levelModel.user_nickname;
    
    
    if (type == XZGradeLevelTypeCharm) {
        
        self.leftImgView.image = [QYCLA_Image qyFunc_imageNamed:[levelModel.user_level qyFunc_returnCharmLevelImageName]];
        self.rightImgView.image = [QYCLA_Image qyFunc_imageNamed:[@([levelModel.user_level integerValue] + 1).stringValue qyFunc_returnCharmLevelImageName]];
        
        NSInteger differenceEx = levelModel.next_level_exp - levelModel.user_exp;
        
        self.tipLab.textColor = (id)kPinkColor;
        
        if (differenceEx <= 0) {
            self.leftImgView.image = [QYCLA_Image qyFunc_imageNamed:[@([levelModel.user_level integerValue] - 1).stringValue qyFunc_returnCharmLevelImageName]];
            self.rightImgView.image = [QYCLA_Image qyFunc_imageNamed:[levelModel.user_level qyFunc_returnCharmLevelImageName]];
            self.tipLab.text = @"恭喜您，魅力达到最高等级！";
        } else {
            
            self.tipLab.text = [NSString stringWithFormat:@"你距离升级还需%ld魅力值", differenceEx];
            self.tipLab.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:self.tipLab.text rangString:@"你距离升级还需"];
        }

        return;
    }
    
    self.tipLab.textColor = (id)kRGBColor(0xFFCE37, 1);
    
    self.leftImgView.image = [QYCLA_Image qyFunc_imageNamed:[levelModel.user_level qyFunc_returnRichLevelImageName]];
    self.rightImgView.image = [QYCLA_Image qyFunc_imageNamed:[@([levelModel.user_level integerValue] + 1).stringValue qyFunc_returnRichLevelImageName]];
    
    
    
    NSInteger differenceEx = levelModel.next_level_exp - levelModel.user_exp;
    
    if (differenceEx <= 0) {
        self.leftImgView.image = [QYCLA_Image qyFunc_imageNamed:[@([levelModel.user_level integerValue] - 1).stringValue qyFunc_returnRichLevelImageName]];
        self.rightImgView.image = [QYCLA_Image qyFunc_imageNamed:[levelModel.user_level qyFunc_returnRichLevelImageName]];
        self.tipLab.text = @"恭喜您，财富达到最高等级！";
    } else {
        
        self.tipLab.text = [NSString stringWithFormat:@"你距离升级还需%ld财富值", differenceEx];
        self.tipLab.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:self.tipLab.text rangString:@"你距离升级还需"];
    }
    
}

@end

