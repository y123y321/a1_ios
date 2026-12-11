
#define MAX_LIMIT 6

#import "QYCLA_SetRoomCodeView.h"

@interface QYCLA_SetRoomCodeView ()<UITextFieldDelegate>
@property (nonatomic, weak) UITextField *qyParm_codeTF;
@end

@implementation QYCLA_SetRoomCodeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"密码设置";
    
    UITextField *qyParm_codeTF = [[UITextField alloc] init];
    qyParm_codeTF.placeholder = @"请输入密码";
    qyParm_codeTF.textColor = kTitleColor666;
    qyParm_codeTF.font = kGlobelRegularFont(14);
    qyParm_codeTF.secureTextEntry = YES;
    qyParm_codeTF.keyboardType = UIKeyboardTypeNumberPad;
    [qyParm_codeTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    qyParm_codeTF.delegate = self;
    [self addSubview:qyParm_codeTF];
    self.qyParm_codeTF = qyParm_codeTF;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    if (model.isRequest == YES && [model.room_auth_flg isEqualToString:@"Y"]) {
        self.qyParm_codeTF.text = kHMD("******");
    }
}

- (void)textFieldDidChange:(UITextField *)textField {
    
    
    
    if (textField == self.qyParm_codeTF) {

        if (textField.text.length > MAX_LIMIT) {
            [Toast showTipsViewWithString:@"密码大于6位长度"];
            textField.text = [textField.text substringWithRange:NSMakeRange(0, MAX_LIMIT)];
        }
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomCodeWithCode:)]) {
            [self.delegate qyFunc_roomCodeWithCode:textField.text];
        }
    }
}


- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    if (textField.text.length < 6) {
        [Toast showTipsViewWithString:@"密码小于6位长度"];
    }
    
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    
    if([string isEqualToString:@"\n"]){




        [textField resignFirstResponder];
        return NO;
    } else if ([string isEqualToString:@""]) {




        
        [self textFieldDidChange:textField];
        return YES;
    } else {
        
        if ([string qyFunc_inputStringIsPureDigital] == NO) {
            [Toast showTipsViewWithString:@"密码必须是6位纯数字"];
            return NO;
        }
        
        return YES;
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat codeTFX = self.titleLabel.right;
    CGFloat codeTFY = 0;
    CGFloat codeTFW = self.width - codeTFX - kScaleWidth(16);
    CGFloat codeTFH = self.height;
    self.qyParm_codeTF.frame = CGRectMake(codeTFX, codeTFY, codeTFW, codeTFH);
}

@end
