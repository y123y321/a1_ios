
#import "QYCLA_TeenagerVerifyView.h"
#import "QYCLA_CLPasswordInputView.h"
#import "AppDelegate.h"
#import "QYCLA_OpenTeanagerModeController.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_TeenagerVerifyView ()<CLPasswordInputViewDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIView *contentView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) QYCLA_CLPasswordInputView *qyParm_passwordView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) CALayer *line;
@end

@implementation QYCLA_TeenagerVerifyView

+ (instancetype)qyFunc_verifyView {
    
    QYCLA_TeenagerVerifyView *view = [[QYCLA_TeenagerVerifyView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    
    return view;
}


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
  
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addObserver];
        
        [self.qyParm_passwordView becomeFirstResponder];
    }
    return self;
}

- (void)qyFunc_addObserver {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    

    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.containerView.top = (self.height - self.containerView.height) * 0.5;;
        
        } else {
            self.containerView.top = (self.height - self.containerView.height) * 0.5 - kScaleWidth(50);
        }
    }];
    
}


- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}

- (void)ksetType:(NSInteger)type{
    NSString *str = @"为呵护未成年人健康，特别推出青少年模式。该模式下部分功能无法正常使用。请监监护人输入监护密码后继续使用。";
    if (type == 2) {
        str = @"为呵护未成年人健康，您在每日晚22时至次日早6时期间无法使用APP，或由监护人输入监护密码后继续使用，请合理安排使用时间。";
    }else if(type == 3){
        str = @"今日您已累计使用APP40分钟。根据青少年模式规则，今日无法使用，或由监护人输入监护密码后继续使用。请合理安排使用时间。";
    }
    self.detailLabel.text = str;
}


- (void)qyFunc_setUpView {
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.width = kScaleWidth(280);
    containerView.left = (self.width - containerView.width) * 0.5;
    containerView.height = kScaleWidth(380);
    containerView.top = (self.height - containerView.height) * 0.5;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIView *contentView = [[UIView alloc] init];
    contentView.backgroundColor = kColor(0xffffff);
    [containerView addSubview:contentView];
    self.contentView = contentView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.image = [QYCLA_Image qyFunc_imageNamed:@"teenager_icon"];

    [self.containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    iconImageView.whc_CenterXToView(0, contentView).whc_TopSpaceEqualViewOffset(contentView, -kScaleWidth(45)).whc_SizeWH(kScaleWidth(125));

    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"青少年模式已开启";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(18);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.numberOfLines = 0;
    detailLabel.text = [NSString stringWithFormat:@"在青少年模式中，每日晚上22时至\n次日早上6时期间无法使用%@APP，\n需要输入密码才能继续使用",kPRODUCTNAME];
    detailLabel.textColor = kTitleColor666;
    detailLabel.font = kGlobelRegularFont(13);
//    detailLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    self.detailLabel.whc_LeftSpace(20).whc_RightSpace(20).whc_TopSpaceToView(kScaleWidth(14), self.titleLabel).whc_HeightAuto();
//    CGFloat detailLabelX = 20;
//    CGFloat detailLabelY = self.titleLabel.bottom + kScaleWidth(14);
//    CGFloat detailLabelW = contentViewW - detailLabelX * 2;
//    CGFloat detailLabelH = [self.detailLabel.text qyFunc_sizeWithFont:self.detailLabel.font maxW:detailLabelW].height;
//    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);

    
   QYCLA_CLPasswordInputView *qyParm_passwordView = [QYCLA_CLPasswordInputView new];
   qyParm_passwordView.delegate = self;
   [contentView addSubview:qyParm_passwordView];
   self.qyParm_passwordView = qyParm_passwordView;
   
   
   [qyParm_passwordView updateWithConfigure:^(CLPasswordInputViewConfigure * _Nonnull qyParm_configure) {
       qyParm_configure.qyParm_squareWidth = kScaleWidth(44);
       qyParm_configure.qyParm_spaceMultiple = 5;
       qyParm_configure.qyParm_passwordNum = 4;
       qyParm_configure.qyParm_rectRadius = kScaleWidth(9);
       qyParm_configure.pointColor = kTitleColor222;
       qyParm_configure.qyParm_rectColor = kTitleColor666;
       qyParm_configure.qyParm_rectBackgroundColor = [UIColor whiteColor];
       qyParm_configure.backgroundColor = [UIColor whiteColor];
       qyParm_configure.qyParm_threePartyKeyboard = NO;
   }];
    

    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setTitle:@"关闭青少年模式" forState:UIControlStateNormal];
    [qyParm_closeButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_closeButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_closeButton addTarget:self action:@selector(qyFunc_close) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    CALayer *line = [CALayer layer];
    line.backgroundColor = kColor(0xf4f5fa).CGColor;
    [contentView.layer addSublayer:line];
    self.line = line;
    
    
}

- (void)qyFunc_close {
    
    if (self.qyParm_passwordView.text.length < 4) {
        [Toast showTipsViewWithString:@"请输入正确的密码"];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("open_flg")] = @"N";




    parameters[kHMD("open_pass")] = self.qyParm_passwordView.text;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/updateTeenagersFlg") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self qyFunc_hideView];
            
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        QYCLA_OpenTeanagerModeController *open = [[QYCLA_OpenTeanagerModeController alloc] init];
        [vc.navigationController pushViewController:open animated:YES];
      
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)passwordInputViewDidChange:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}
- (void)passwordInputViewCompleteInput:(QYCLA_CLPasswordInputView *)passwordInputView {
   [self endEditing:YES];
    
}
- (void)passwordInputViewDidDeleteBackward:(QYCLA_CLPasswordInputView *)passwordInputView {
   
}
- (void)passwordInputViewBeginInput:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}
- (void)passwordInputViewEndInput:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesBegan:touches withEvent:event];
    [self endEditing:YES];
}

- (void)qyFunc_showView {
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [delegate.window addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.bottom = 0;
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = kRGBColor(0x000000, 0.5);
        self.containerView.top = (self.height - self.containerView.height) * 0.5;
        
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
           
       self.backgroundColor = [UIColor clearColor];
       self.containerView.top = self.height;
           
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat contentViewX = 0;
    CGFloat contentViewY = kScaleWidth(42);
    CGFloat contentViewW = self.containerView.width - contentViewX * 2;
    CGFloat contentViewH = self.containerView.height - contentViewY;
    self.contentView.frame = CGRectMake(contentViewX, contentViewY, contentViewW, contentViewH);
    [self.contentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(7.5)];
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(52 + 40);
    CGFloat titleLabelW = contentViewW - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(20);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    
    CGFloat closeButtonH = kScaleWidth(40);
    CGFloat closeButtonX = 0;
    CGFloat closeButtonY = contentViewH - closeButtonH;
    CGFloat closeButtonW = contentViewW - closeButtonX * 2;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    CGFloat lineX = 0;
    CGFloat lineY = closeButtonY;
    CGFloat lineW = contentViewW - lineX * 2;
    CGFloat lineH = 0.5;
    self.line.frame = CGRectMake(lineX, lineY, lineW, lineH);
    

    CGFloat passwordViewH = ceil(kScaleWidth(60));
    CGFloat passwordViewX = 0;
    CGFloat passwordViewY = closeButtonY - passwordViewH - kScaleWidth(24);
    CGFloat passwordViewW = contentViewW - passwordViewX * 2;
    self.qyParm_passwordView.frame = CGRectMake(passwordViewX, passwordViewY, passwordViewW, passwordViewH);
    
}

@end
