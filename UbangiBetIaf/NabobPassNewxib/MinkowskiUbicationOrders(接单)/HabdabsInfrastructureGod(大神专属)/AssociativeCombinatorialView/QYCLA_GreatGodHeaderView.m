
#import "QYCLA_GreatGodHeaderView.h"
#import "QYCLA_GradientProgressView.h"
#import "QYCLA_SkillModel.h"

#import "QYCLA_MainOrderVC.h"
#import "QYCLA_XZSkillManagementVC.h"

#import "QYCLA_GradeMainVC.h"
#import "QYCLA_XZGodIncomeListVC.h"


@interface QYCLA_GreatGodHeaderView ()

@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;

@property (strong, nonatomic) UIImageView *leftImgView;
@property (strong, nonatomic) UIImageView *rightImgView;
@property (strong, nonatomic) UILabel *tipLab;
@property (strong, nonatomic) QYCLA_GradientProgressView *progressView;


@property (strong, nonatomic) UIButton *btn1;
@property (strong, nonatomic) UIButton *btn2;
@property (strong, nonatomic) UIButton *btn3;
@property (strong, nonatomic) UIButton *btn4;



@end

@implementation QYCLA_GreatGodHeaderView


- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(490));
        [self initUI];
        
        [self realodHeader];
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
    
    
    UIView *bgCtView1 = [[UIView alloc] init];
    bgCtView1.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView1];
    
    [bgCtView1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgCtView.mas_bottom).offset(kMargin16);
        make.left.right.equalTo(bgCtView);
        make.height.offset(kScaleWidth(136));
    }];
    
    
    NSArray *titls = @[@"0.00\n累计收益",@"0.00\n今日收益",@"0.00\n本周收益",@"0.00\n上周收益"];
    NSMutableArray *arr = @[].mutableCopy;
    [titls enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
    
        UIButton *defaultBtn = [[UIButton alloc] init];

        [defaultBtn setTitleColor:kTitleColor222 forState:(UIControlStateNormal)];
        [defaultBtn setTitle:obj forState:(UIControlStateNormal)];
        defaultBtn.titleLabel.numberOfLines = 0;
        defaultBtn.titleLabel.textAlignment = NSTextAlignmentCenter;
        defaultBtn.titleLabel.font = kGlobelMediumFont(14);
        [defaultBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *sender) {

            
        }];
        [bgCtView1 addSubview:defaultBtn];
        
        if (idx == 0) {
            _btn1 = defaultBtn;
            [defaultBtn mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.offset(kMargin16);
                make.centerX.equalTo(bgCtView1);
            }];
        } else {
            [arr addObject:defaultBtn];
            if (idx == 1) {
                self.btn2 = defaultBtn;
            } else if (idx == 2) {
                self.btn3 = defaultBtn;
            } else if (idx == 3) {
                self.btn4 = defaultBtn;
            }
        }
        
    }];
    
    
    [arr mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(0) leadSpacing:kScaleWidth(0) tailSpacing:kScaleWidth(0)];
    [arr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_btn1.mas_bottom).offset(kScaleWidth(8));
    }];
    
    
    UIView *bgCtView2 = [[UIView alloc] init];
    bgCtView2.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView2];
    
    [bgCtView2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgCtView1.mas_bottom).offset(kMargin16);
        make.left.right.equalTo(bgCtView1);
        make.height.offset(kScaleWidth(102));
    }];
    
    NSArray *cellCogifs = @[@{@"icon":@"page_icon_order",@"name":@"订单记录"},@{@"icon":@"icon_skills",@"name":@"陪伴技能管理"}];
    
    MJWeakSelf;
    [cellCogifs enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        XZDefaultCell *cell = [[XZDefaultCell alloc] init];
        [cell setLeftImgName:obj[kHMD("icon")] title:obj[kHMD("name")] isShowRight:true];


        cell.cilkAction = ^{
            [weakSelf pushVCType:idx];
        };
        [bgCtView2 addSubview:cell];
    }];
    
    [bgCtView2.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [bgCtView2.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(bgCtView2);
        make.height.equalTo(bgCtView2).multipliedBy(0.5);
    }];
    
    
    UIButton *whBtn = [[UIButton alloc] init];
    [whBtn setImage:kIMAGEMake(kHMD("skill_icon_state")) forState:(UIControlStateNormal)];

    [bgCtView addSubview:whBtn];
    
    [whBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.right.offset(-kScaleWidth(8));
        make.width.height.offset(kScaleWidth(12));
    }];
    
    
    UIButton *zdBtn = [[UIButton alloc] init];
    [zdBtn setImage:kIMAGEMake(kHMD("skill_icon_earning")) forState:(UIControlStateNormal)];

    
    [bgCtView1 addSubview:zdBtn];
    
    [zdBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.right.offset(-kScaleWidth(8));
        make.width.height.offset(kScaleWidth(12));
    }];
    
    
    [_iconImgV qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(50)];
    [bgCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    [bgCtView1 qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    [bgCtView2 qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    
    [zdBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        QYCLA_XZGodIncomeListVC *vc = [QYCLA_XZGodIncomeListVC new];
        [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
    }];
    
    [whBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        
        QYCLA_GradeMainVC *vc = [[QYCLA_GradeMainVC alloc] init];
        [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [zdBtn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
        [whBtn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    });
}

- (void)pushVCType:(NSInteger)type {
    
    UIViewController *vc = nil;
    if (type == 0) {
        QYCLA_MainOrderVC *ordervc = [[QYCLA_MainOrderVC alloc] init];
        ordervc.qyParm_urlString = kHMD("technician/order/getList");

        vc = ordervc;
        [QYCLA_BuriedPointTool insertData:kHMD("apply_order_record")];

    } else if (type == 1) {
        vc = [[QYCLA_XZSkillManagementVC alloc] init];
    }
    
    [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:YES];
    
    



    
}

- (void)realodHeader {
    
    [_iconImgV qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar completion:nil];
    _nameLab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
}

- (void)setInfoModel:(XZSkillMyInfoModel *)infoModel {
    _infoModel = infoModel;
    
    [self qyFunc_setButtonArributedWithButton:self.btn1 totalString:[NSString stringWithFormat:@"%.2lf",infoModel.user_technician_total_dot] rangeString:@"累计收益"];
    [self qyFunc_setButtonArributedWithButton:self.btn2 totalString:[NSString stringWithFormat:@"%.2lf",infoModel.today_dot] rangeString:@"今日收益"];
    [self qyFunc_setButtonArributedWithButton:self.btn3 totalString:[NSString stringWithFormat:@"%.2lf",infoModel.week_dot] rangeString:@"本周收益"];
    [self qyFunc_setButtonArributedWithButton:self.btn4 totalString:[NSString stringWithFormat:@"%.2lf",infoModel.last_week_dot] rangeString:@"上周收益"];
    
    
    float maxCount = infoModel.technician_user_level.technician_level_exp.floatValue + infoModel.technician_user_level.technician_user_exp.floatValue;
    
    
    float fix = (float)infoModel.technician_user_level.technician_user_exp.floatValue/maxCount;
    if(isnan(fix)) fix = 0;
    self.progressView.progress = fix;
    
    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:@"距离升级还差"];
    baseString.yy_font = kGlobelRegularFont(10);
    baseString.yy_color = kTitleColor999;
    
    NSMutableAttributedString *baseString1 = [[NSMutableAttributedString alloc] initWithString:infoModel.technician_user_level.technician_level_exp];
    baseString1.yy_font = kGlobelRegularFont(10);
    baseString1.yy_color= kColor(0x54A0FF);
    [baseString appendAttributedString:baseString1];
    self.tipLab.attributedText = baseString;
    
    
    self.leftImgView.image = [UIImage imageNamed:[infoModel.technician_user_level.technician_user_level qyFunc_returnSkillLevelImageName]];
    self.rightImgView.image = [UIImage imageNamed:[@(infoModel.technician_user_level.technician_user_level.intValue + 1).stringValue qyFunc_returnSkillLevelImageName]];
    
}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:totalString];
    
    NSInteger index = button == self.btn1 ? 20 : 16;
    title.yy_font = kGlobelMediumFont(index);
    title.yy_color= kTitleColor222;
    
    NSMutableAttributedString *time = [[NSMutableAttributedString alloc] initWithString:rangeString];
    time.yy_font = kGlobelMediumFont(10);
    time.yy_color= kTitleColor666;
    
    [title yy_appendString:@"\n"];



    [title appendAttributedString:time];
    title.yy_lineSpacing = 1;
    title.yy_alignment = NSTextAlignmentCenter;
    [button setAttributedTitle:title forState:UIControlStateNormal];
}


@end
