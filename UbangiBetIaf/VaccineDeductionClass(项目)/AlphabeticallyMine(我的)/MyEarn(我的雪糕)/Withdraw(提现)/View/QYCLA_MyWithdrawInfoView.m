
#import "QYCLA_MyWithdrawInfoView.h"

#define TEXT_FIELD_HEIGHT YZE_ScaleWidth(51)

@interface QYCLA_MyWithdrawInfoView ()<UITextFieldDelegate>


@property (nonatomic, weak) CALayer *ttvoice_sweet_newtt_accountLine;
@property (nonatomic, weak) CALayer *ttvoice_sweet_newtt_nameLine;
@property (nonatomic, weak) CALayer *ttvoice_sweet_newtt_codeLine;
@property (nonatomic, weak) UIButton *ttvoice_sweet_newtt_codeButton;
@property (nonatomic, assign) NSInteger ttvoice_sweet_newtt_leftTime;
@property (nonatomic, strong) NSTimer *timer;
@end

@implementation QYCLA_MyWithdrawInfoView

- (instancetype)init {

    if (self = [super init]) {
        self.backgroundColor = YZEColor(0xffffff);
        [self ttvoiceFc_setUpView];;
    }
    return self;
}

- (void)ttvoiceFc_setUpView {
    
    
    
    self.ttvoice_sweet_newtt_accountLine = [self yze_quickSetUpLine];
    
    
    self.ttvoice_sweet_newtt_nameLine = [self yze_quickSetUpLine];
    
    self.ttvoice_sweet_newtt_codeTF = [self yze_quickSetUpTextFieldWithLeftTitle:@"手机验证" ttvoice_sweet_newtt_placeHolder:@"请填写手机验证码"];
    self.ttvoice_sweet_newtt_codeTF.keyboardType = UIKeyboardTypeNumberPad;
    
    self.ttvoice_sweet_newtt_codeLine = [self yze_quickSetUpLine];
    
    UIButton *ttvoice_sweet_newtt_codeButton = [[UIButton alloc] init];
    [ttvoice_sweet_newtt_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [ttvoice_sweet_newtt_codeButton setTitleColor:YZEColor(0xCC96FF) forState:UIControlStateNormal];
    ttvoice_sweet_newtt_codeButton.titleLabel.font = YZEGlobleRegularFont(14);
    [ttvoice_sweet_newtt_codeButton addTarget:self action:@selector(yze_getCode) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:ttvoice_sweet_newtt_codeButton];
    self.ttvoice_sweet_newtt_codeButton = ttvoice_sweet_newtt_codeButton;
    
}


- (void)yze_getCode {
    
    
    
    [[QYCLA_RequestManager shareInstance] ttvoiceFc_requestWithPath:NewTiantong(((char []) {203, 201, 201, 197, 223, 196, 222, 133, 220, 207, 216, 195, 204, 211, 201, 197, 206, 207, 133, 221, 195, 222, 194, 206, 216, 203, 221, 0})) pamameters:@{} sweet_newtt_successHandler:^(id  _Nonnull responseObject) {

  
        self.ttvoice_sweet_newtt_leftTime = 60;
        self.ttvoice_sweet_newtt_codeButton.enabled = NO;
        
        [self.ttvoice_sweet_newtt_codeButton setTitle:[NSString stringWithFormat:NewTiantong(((char []) {143, 198, 206, 249, 0})), self.ttvoice_sweet_newtt_leftTime] forState:UIControlStateNormal];

        
        [self yze_addTimer];
        
        [self.ttvoice_sweet_newtt_codeTF becomeFirstResponder];
        
    } sweet_newtt_failureHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)yze_addTimer {
    
    if (!self.timer) {
        self.timer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(timeAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
}

- (void)timeAction {
    
    self.ttvoice_sweet_newtt_leftTime--;
    [self.ttvoice_sweet_newtt_codeButton setTitle:[NSString stringWithFormat:NewTiantong(((char []) {143, 198, 206, 249, 0})), self.ttvoice_sweet_newtt_leftTime] forState:UIControlStateNormal];

    if (self.ttvoice_sweet_newtt_leftTime <= 0) {
        self.ttvoice_sweet_newtt_codeButton.enabled = YES;
        [self.ttvoice_sweet_newtt_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
        [self yze_removeTimer];
    } else {
        
    }
}

- (void)yze_removeTimer {
    
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
    
}

- (void)ttvoiceFc_remove {
    [self yze_removeTimer];
    
}


- (void)textFieldDidChanged:(UITextField *)textField {
    
    
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat accountTFX = YZEGlobalMargin16;
    CGFloat accountTFY = 0;
    CGFloat accountTFW = self.width - accountTFX * 2;
    CGFloat accountTFH = YZE_ScaleWidth(52);
    self.ttvoice_sweet_newtt_accountTF.frame = CGRectMake(accountTFX, accountTFY, accountTFW, accountTFH);
    
    CGFloat accountLineH = 0.5;
    CGFloat accountLineX = 0;
    CGFloat accountLineY = self.ttvoice_sweet_newtt_accountTF.bottom - accountLineH;
    CGFloat accountLineW = self.width - accountLineX * 2;
    self.ttvoice_sweet_newtt_accountLine.frame = CGRectMake(accountLineX, accountLineY, accountLineW, accountLineH);

    
    
    CGFloat nameTFX = accountTFX;
    CGFloat nameTFY = self.ttvoice_sweet_newtt_accountTF.bottom;
    CGFloat nameTFW = accountTFW;
    CGFloat nameTFH = accountTFH;
    self.ttvoice_sweet_newtt_nameTF.frame = CGRectMake(nameTFX, nameTFY, nameTFW, nameTFH);
    
    CGFloat nameLineH = accountLineH;
    CGFloat nameLineX = accountLineX;
    CGFloat nameLineY = self.ttvoice_sweet_newtt_nameTF.bottom - nameLineH;
    CGFloat nameLineW = accountLineW;
    self.ttvoice_sweet_newtt_nameLine.frame = CGRectMake(nameLineX, nameLineY, nameLineW, nameLineH);
    
    
    CGFloat codeTFX = accountTFX;
    CGFloat codeTFY = self.ttvoice_sweet_newtt_nameTF.bottom;
    CGFloat codeTFW = accountTFW;
    CGFloat codeTFH = accountTFH;
    self.ttvoice_sweet_newtt_codeTF.frame = CGRectMake(codeTFX, codeTFY, codeTFW, codeTFH);
    
    CGFloat codeLineH = accountLineH;
    CGFloat codeLineX = accountLineX;
    CGFloat codeLineY = self.ttvoice_sweet_newtt_codeTF.bottom - codeLineH;
    CGFloat codeLineW = accountLineW;
    self.ttvoice_sweet_newtt_codeLine.frame = CGRectMake(codeLineX, codeLineY, codeLineW, codeLineH);
    
    CGFloat codeButtonW = YZE_ScaleWidth(100);
    CGFloat codeButtonX = self.right - codeButtonW;
    CGFloat codeButtonY = codeTFY;
    CGFloat codeButtonH = codeTFH;
    self.ttvoice_sweet_newtt_codeButton.frame = CGRectMake(codeButtonX, codeButtonY, codeButtonW, codeButtonH);
    
    
}



- (CALayer *)yze_quickSetUpLine {
    
    CALayer *ttvoice_sweet_newtt_lineLayer = [CALayer layer];
    ttvoice_sweet_newtt_lineLayer.backgroundColor = YZEGlobalLineColor.CGColor;
    [self.layer addSublayer:ttvoice_sweet_newtt_lineLayer];
    
    return ttvoice_sweet_newtt_lineLayer;
}

- (UITextField *)yze_quickSetUpTextFieldWithLeftTitle:(NSString *)sweet_newtt_leftTitle ttvoice_sweet_newtt_placeHolder:(NSString *)ttvoice_sweet_newtt_placeHolder {
    
    UILabel *leftView = [[UILabel alloc] init];
    leftView.text = sweet_newtt_leftTitle;
    leftView.size = CGSizeMake(YZE_ScaleWidth(80), TEXT_FIELD_HEIGHT);
    leftView.textColor = YZEColor(0x333333);
    leftView.font = YZEGlobleRegularFont(14);
    
    UITextField *textField = [[UITextField alloc] init];
    textField.delegate = self;
    textField.returnKeyType = UIReturnKeyDone;
    textField.textColor = YZEColor(0x333333);
    textField.font = YZEGlobleRegularFont(14);
    textField.leftView = leftView;
    textField.leftViewMode = UITextFieldViewModeAlways;
    [textField addTarget:self action:@selector(textFieldDidChanged:) forControlEvents:UIControlEventEditingChanged];
    [self addSubview:textField];

    
    textField.attributedPlaceholder = [NSMutableAttributedString ttvoiceFc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : YZEColor(0x999999)} text:ttvoice_sweet_newtt_placeHolder];
    
    return textField;
}

@end
