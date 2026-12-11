
#import "QYCLA_TeenagerPasswordManagerBaseController.h"
#import "QYCLA_YZEDelayTool.h"
@interface QYCLA_TeenagerPasswordManagerBaseController ()<CLPasswordInputViewDelegate>
@property (nonatomic, strong) QYCLA_YZEDelayTool *qyParm_tool;
@end

@implementation QYCLA_TeenagerPasswordManagerBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);

    self.gk_navTitle = @"青少年模式";
    
    [self qyFunc_setUpView];
    
    [self qyFunc_config];
    
    [self.qyParm_passwordView becomeFirstResponder];
}



- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(22);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kTitleColor666;
    detailLabel.font = kGlobelRegularFont(12);
    detailLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:detailLabel];
    self.detailLabel = detailLabel;
    

    QYCLA_CLPasswordInputView *qyParm_passwordView = [QYCLA_CLPasswordInputView new];
    qyParm_passwordView.delegate = self;
    [self.view addSubview:qyParm_passwordView];
    self.qyParm_passwordView = qyParm_passwordView;
    
    
    [qyParm_passwordView updateWithConfigure:^(CLPasswordInputViewConfigure * _Nonnull qyParm_configure) {
        qyParm_configure.qyParm_squareWidth = kScaleWidth(50);
        qyParm_configure.qyParm_spaceMultiple = 5;
        qyParm_configure.qyParm_passwordNum = 4;
        qyParm_configure.qyParm_rectRadius = kScaleWidth(9);
        qyParm_configure.pointColor = kTitleColor666;
        qyParm_configure.qyParm_rectColor = kTitleColor666;
        qyParm_configure.qyParm_rectBackgroundColor = [UIColor whiteColor];
        qyParm_configure.backgroundColor = [UIColor whiteColor];
        qyParm_configure.qyParm_threePartyKeyboard = NO;
    }];
    
    
}

- (void)qyFunc_config {
    
}

- (void)passwordInputViewDidChange:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}
- (void)passwordInputViewCompleteInput:(QYCLA_CLPasswordInputView *)passwordInputView {
    [self.view endEditing:YES];
    [self qyFunc_didCompleteInputPassword:passwordInputView.text];
}
- (void)passwordInputViewDidDeleteBackward:(QYCLA_CLPasswordInputView *)passwordInputView {
   
}
- (void)passwordInputViewBeginInput:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}
- (void)passwordInputViewEndInput:(QYCLA_CLPasswordInputView *)passwordInputView {
    
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesBegan:touches withEvent:event];
    [self.view endEditing:YES];
}

- (void)qyFunc_didCompleteInputPassword:(NSString *)password {
    
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        
        
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(57) + kNavigationBarHeight;
    CGFloat titleLabelW = self.view.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(25);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
 
    
    CGFloat detailLabelX = 0;
    CGFloat detailLabelY = self.titleLabel.bottom + kScaleWidth(17);
    CGFloat detailLabelW = self.view.width - detailLabelX * 2;
    CGFloat detailLabelH = kScaleWidth(16);
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
    CGFloat inputViewX = 0;
    CGFloat inputViewY = self.detailLabel.bottom + kScaleWidth(55);
    CGFloat inputViewW = self.view.width - inputViewX * 2;
    CGFloat inputViewH = ceil(kScaleWidth(56));
    self.qyParm_passwordView.frame = CGRectMake(inputViewX, inputViewY, inputViewW, inputViewH);
    
}

@end
