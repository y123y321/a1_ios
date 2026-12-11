
#define TEXT_FIELD_HEIGHT  YZE_ScaleWidth(57)

#import "QYCLA_MyWithdrawView.h"

@interface QYCLA_MyWithdrawView ()<UITextFieldDelegate>

@property (nonatomic, weak) UILabel *ttvoice_sweet_newtt_withdrawLabel;

@property (nonatomic, weak) CALayer *ttvoice_sweet_newtt_lineLayer;
@property (nonatomic, weak) UILabel *ttvoice_sweet_newtt_canWithdrawLabel;
@property (nonatomic, weak) UIButton *ttvoice_sweet_newtt_allButton;
@property (nonatomic, assign) CGFloat ttvoice_sweet_newtt_canWithdraw;
@end

@implementation QYCLA_MyWithdrawView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = YZEColor(0xffffff);
        [self ttvoiceFc_setUpView];
    }
    return self;
}

- (void)ttvoiceFc_setUpView {
    
    UILabel *ttvoice_sweet_newtt_withdrawLabel = [[UILabel alloc] init];
    ttvoice_sweet_newtt_withdrawLabel.text = @"提现金额";
    ttvoice_sweet_newtt_withdrawLabel.textColor = YZEColor(0x333333);
    ttvoice_sweet_newtt_withdrawLabel.font = YZEGlobleRegularFont(14);
    [self addSubview:ttvoice_sweet_newtt_withdrawLabel];
    self.ttvoice_sweet_newtt_withdrawLabel = ttvoice_sweet_newtt_withdrawLabel;
    
    
    UILabel *leftView = [[UILabel alloc] init];
    leftView.text = @"¥";




    leftView.size = CGSizeMake(YZE_ScaleWidth(32), TEXT_FIELD_HEIGHT);
    leftView.textColor = YZEGlobalPurpleColor;
    leftView.font = YZEGlobleRegularFont(25);
    
    UITextField *ttvoice_sweet_newtt_withdrawTF = [[UITextField alloc] init];
    ttvoice_sweet_newtt_withdrawTF.delegate = self;
    ttvoice_sweet_newtt_withdrawTF.returnKeyType = UIReturnKeyDone;
    ttvoice_sweet_newtt_withdrawTF.keyboardType = UIKeyboardTypeNumberPad;
    ttvoice_sweet_newtt_withdrawTF.textColor = YZEColor(0x333333);
    ttvoice_sweet_newtt_withdrawTF.font = YZEGlobleRegularFont(14);
    ttvoice_sweet_newtt_withdrawTF.leftView = leftView;
    ttvoice_sweet_newtt_withdrawTF.leftViewMode = UITextFieldViewModeAlways;
    [ttvoice_sweet_newtt_withdrawTF addTarget:self action:@selector(textFieldDidChanged:) forControlEvents:UIControlEventEditingChanged];
    [self addSubview:ttvoice_sweet_newtt_withdrawTF];
    self.ttvoice_sweet_newtt_withdrawTF = ttvoice_sweet_newtt_withdrawTF;
    
    ttvoice_sweet_newtt_withdrawTF.attributedPlaceholder = [NSMutableAttributedString ttvoiceFc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : YZEColor(0x999999)} text:[NSString stringWithFormat:@"请输入提现金额，提现金额不低于%@元", [QYCLA_UserDefaults ttvoiceFc_getConfigModel].withdraw_min_money]];
    

    
    CALayer *ttvoice_sweet_newtt_lineLayer = [CALayer layer];
    ttvoice_sweet_newtt_lineLayer.backgroundColor = YZEGlobalLineColor.CGColor;
    [self.layer addSublayer:ttvoice_sweet_newtt_lineLayer];
    self.ttvoice_sweet_newtt_lineLayer = ttvoice_sweet_newtt_lineLayer;
    
    UILabel *ttvoice_sweet_newtt_canWithdrawLabel = [[UILabel alloc] init];
    ttvoice_sweet_newtt_canWithdrawLabel.textColor = YZEColor(0x666666);
    ttvoice_sweet_newtt_canWithdrawLabel.font = YZEGlobleRegularFont(14);
    [self addSubview:ttvoice_sweet_newtt_canWithdrawLabel];
    self.ttvoice_sweet_newtt_canWithdrawLabel = ttvoice_sweet_newtt_canWithdrawLabel;
    
    
    NSString *all = @"全部提现";
    UIButton *ttvoice_sweet_newtt_allButton = [[UIButton alloc] init];
    [ttvoice_sweet_newtt_allButton setTitle:all forState:UIControlStateNormal];
    [ttvoice_sweet_newtt_allButton setTitleColor:YZEGlobalPurpleColor forState:UIControlStateNormal];
    ttvoice_sweet_newtt_allButton.titleLabel.font = YZEGlobleRegularFont(14);
    [ttvoice_sweet_newtt_allButton addTarget:self action:@selector(yze_touchAll) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:ttvoice_sweet_newtt_allButton];
    self.ttvoice_sweet_newtt_allButton = ttvoice_sweet_newtt_allButton;
    
}

- (void)ttvoiceFc_updateCanWithdraw:(NSString *)ttvoice_sweet_newtt_canWithdraw {
    
    self.ttvoice_sweet_newtt_canWithdraw = [ttvoice_sweet_newtt_canWithdraw floatValue];
    
    self.ttvoice_sweet_newtt_canWithdrawLabel.text = [NSString stringWithFormat:@"可提现金额：%.2f元", self.ttvoice_sweet_newtt_canWithdraw];
    
}



- (void)yze_touchAll {
    
    self.ttvoice_sweet_newtt_withdrawTF.text = [NSString stringWithFormat:NewTiantong(((char []) {143, 132, 152, 204, 0})), self.ttvoice_sweet_newtt_canWithdraw];

    
    
}


- (void)textFieldDidChanged:(UITextField *)textField {
    
    if ([textField.text doubleValue] > self.ttvoice_sweet_newtt_canWithdraw) {
        [self yze_touchAll];
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    return NO;
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    
    if([string isEqualToString:@"\n"]){




        [textField resignFirstResponder];
        return NO;
    } else if ([string isEqualToString:@""]) {




        
        [self textFieldDidChanged:textField];
        return YES;
    } else {
        
        if ([string ttvoiceFc_inputStringIsPureDigital] == NO) {
            [QYCLA_Toast showTipsViewWithString:@"提现金额必须是纯数字"];
            return NO;
        }
        
        return YES;
    }
    
    return YES;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat withdrawLabelX = YZEGlobalMargin16;
    CGFloat withdrawLabelY = YZE_ScaleWidth(20);
    CGFloat withdrawLabelW = YZE_ScaleWidth(100);
    CGFloat withdrawLabelH = YZE_ScaleWidth(16);
    self.ttvoice_sweet_newtt_withdrawLabel.frame = CGRectMake(withdrawLabelX, withdrawLabelY, withdrawLabelW, withdrawLabelH);
    
    
    CGFloat withdrawTFX = YZEGlobalMargin16;
    CGFloat withdrawTFY = self.ttvoice_sweet_newtt_withdrawLabel.bottom + YZE_ScaleWidth(6);
    CGFloat withdrawTFW = self.width - withdrawTFX;
    CGFloat withdrawTFH = TEXT_FIELD_HEIGHT;
    self.ttvoice_sweet_newtt_withdrawTF.frame = CGRectMake(withdrawTFX, withdrawTFY, withdrawTFW, withdrawTFH);
    
    
    CGFloat lineLayerX = 0;
    CGFloat lineLayerY = self.ttvoice_sweet_newtt_withdrawTF.bottom;
    CGFloat lineLayerW = self.width - lineLayerX * 2;
    CGFloat lineLayerH = 0.5;
    self.ttvoice_sweet_newtt_lineLayer.frame = CGRectMake(lineLayerX, lineLayerY, lineLayerW, lineLayerH);
    
    
    CGFloat canWithdrawLabelX = YZEGlobalMargin16;
    CGFloat canWithdrawLabelY = self.ttvoice_sweet_newtt_lineLayer.bottom;
    CGFloat canWithdrawLabelW = YZE_ScaleWidth(250);
    CGFloat canWithdrawLabelH = YZE_ScaleWidth(54);
    self.ttvoice_sweet_newtt_canWithdrawLabel.frame = CGRectMake(canWithdrawLabelX, canWithdrawLabelY, canWithdrawLabelW, canWithdrawLabelH);
    
    
    CGFloat allButtonW = [self.ttvoice_sweet_newtt_allButton.titleLabel.text ttvoiceFc_sizeWithFont:self.ttvoice_sweet_newtt_allButton.titleLabel.font].width;
    CGFloat allButtonX = self.width - allButtonW - YZEGlobalMargin16;
    CGFloat allButtonY = canWithdrawLabelY;
    CGFloat allButtonH = canWithdrawLabelH;
    self.ttvoice_sweet_newtt_allButton.frame = CGRectMake(allButtonX, allButtonY, allButtonW, allButtonH);
}


@end
