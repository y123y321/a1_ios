
#import "QYCLA_TeanagerModeStatusController.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_TeanagerModeStatusController ()
//@property (nonatomic, weak) UIView *qyParm_firstDotView;
//@property (nonatomic, weak) YYLabel *qyParm_firstDetailLabel;
//@property (nonatomic, weak) UIView *qyParm_secondDotView;
//@property (nonatomic, weak) YYLabel *qyParm_secondDetailLabel;
@property (nonatomic, weak) UIButton *qyParm_planButton;
@end

@implementation QYCLA_TeanagerModeStatusController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);

    self.gk_navTitle = @"青少年模式";
    
    [self qyFunc_setUpView];
    
    [self qyFunc_config];
}

- (void)qyFunc_config {
    
}

- (void)qyFunc_setUpView {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.view addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(22);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    
    NSArray *starray = @[@"在青少年模式中，部分功能将被限制使用，请监护人主动开启，设置密码。",@"每天使用时间为40分钟，单日使用超过40分钟，需要输入密码才能使用。",[NSString stringWithFormat:@"每日晚22时至次日早6时期间无法使用%@APP。",kPRODUCTNAME],@"青少年模式是本产品位促进青少年健康成长做出的一次尝试，我们有限针对核心场景进行优化，也将继续致力于优化更多场景。"];
    
    
    
    UIView *tview = [UIView new];
    [self.view addSubview:tview];
    tview.whc_TopSpace(kScaleWidth(250) + kNavigationBarHeight);
    for (int i = 0; i<starray.count; i++) {
        UIView *dotView = [[UIView alloc] init];
        dotView.backgroundColor = kTitleColor222;
        [self.view addSubview:dotView];
        
        dotView.whc_SizeWH(kScaleWidth(4)).whc_LeftSpace(kScaleWidth(19)).whc_TopSpaceToView(kScaleWidth(24), tview);
        dotView.layer.cornerRadius = kScaleWidth(2);

        
        UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12)];
        lab.numberOfLines = 0;
        lab.text = starray[i];
        [self.view addSubview:lab];
        tview = lab;
        
        lab.whc_TopSpaceEqualViewOffset(dotView, -kScaleWidth(8)).whc_LeftSpace(kScaleWidth(33)).whc_RightSpace(kScaleWidth(28)).whc_HeightAuto();
    }
    
    
    
    
    
    
    UIButton *qyParm_planButton = [[UIButton alloc] init];
    [qyParm_planButton setTitle:[NSString stringWithFormat:@"了解《%@未成年人保护计划》",kPRODUCTNAME] forState:UIControlStateNormal];
    [qyParm_planButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    qyParm_planButton.titleLabel.font = kGlobelRegularFont(13);
    [qyParm_planButton addTarget:self action:@selector(qyFunc_plan) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_planButton];
    self.qyParm_planButton = qyParm_planButton;
    
    
    QYCLA_GradientButton *qyParm_operationButtion = [[QYCLA_GradientButton alloc] init];
    [qyParm_operationButtion setTitleColor:kColor(0xFEFEFE) forState:UIControlStateNormal];
    qyParm_operationButtion.titleLabel.font = kGlobelRegularFont(14);
    qyParm_operationButtion.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_operationButtion.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_operationButtion addTarget:self action:@selector(qyFunc_operation) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_operationButtion];
    self.qyParm_operationButtion = qyParm_operationButtion;
    
    
}


- (void)qyFunc_plan {
    
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCOTeenagerPlanProtocol qyFunc_returnWebUrl]];
    
}

- (void)qyFunc_operation {
    
    
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    CGFloat iconImageViewW = kScaleWidth(207);
    CGFloat iconImageViewH = kScaleWidth(175);
    CGFloat iconImageViewX = (self.view.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = kScaleWidth(10) + kNavigationBarHeight;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.iconImageView.bottom;
    CGFloat titleLabelW = self.view.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(25);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    
    
    CGFloat operationButtionW = kScaleWidth(270);
    CGFloat operationButtionH = kScaleWidth(40);
    CGFloat operationButtionX = (self.view.width - operationButtionW) * 0.5;
    CGFloat operationButtionY = self.view.height - kSafeAreaBottomHeight - kScaleWidth(44) - operationButtionH - kNavigationBarHeight;
    self.qyParm_operationButtion.frame = CGRectMake(operationButtionX, operationButtionY, operationButtionW, operationButtionH);
    [self.qyParm_operationButtion qyFunc_cornerAllCornersWithCornerRadius:operationButtionH * 0.5];
    
    CGFloat planButtonW = operationButtionW;
    CGFloat planButtonH = operationButtionH;
    CGFloat planButtonX = operationButtionX;
    CGFloat planButtonY = operationButtionY - planButtonH;
    self.qyParm_planButton.frame = CGRectMake(planButtonX, planButtonY, planButtonW, planButtonH);
    
}


@end
