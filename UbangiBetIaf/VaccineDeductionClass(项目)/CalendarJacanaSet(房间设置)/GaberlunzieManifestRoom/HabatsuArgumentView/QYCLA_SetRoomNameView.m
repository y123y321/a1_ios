


#import "QYCLA_SetRoomNameView.h"

@interface QYCLA_SetRoomNameView ()<UITextFieldDelegate>

@property (nonatomic, weak) UITextField *qyParm_roomnameTF;


@end

@implementation QYCLA_SetRoomNameView



- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
   
    self.titleLabel.text = @"房间名称";

    UITextField *qyParm_roomnameTF = [[UITextField alloc] init];
    qyParm_roomnameTF.placeholder = @"请输入房间名称";
    qyParm_roomnameTF.textColor = kTitleColor666;
    qyParm_roomnameTF.font = kGlobelRegularFont(14);
    qyParm_roomnameTF.delegate = self;
    [qyParm_roomnameTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [self addSubview:qyParm_roomnameTF];
    self.qyParm_roomnameTF = qyParm_roomnameTF;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    self.qyParm_roomnameTF.text = model.room_name;
    
}

- (void)textFieldDidChange:(UITextField *)textField {
    
    if (textField == self.qyParm_roomnameTF) {
    
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomNameWithName:)]) {
            [self.delegate qyFunc_roomNameWithName:textField.text];
        }
    }
}

- (void)textFieldDidEndEditing:(UITextField *)textField reason:(UITextFieldDidEndEditingReason)reason  API_AVAILABLE(ios(10.0)){
    NSString *text = textField.text;
    if(text.length > MAX_LIMIT) {
        [Toast showTipsViewWithString:@"房间名称超过最大限制20个字"];
        NSString *s = [text substringToIndex:MAX_LIMIT];
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomNameWithName:)]) {
            [self.delegate qyFunc_roomNameWithName:s];
        }
    } else if (text.length < MIN_LIMIT) {
        [Toast showTipsViewWithString:@"房间名称不能小于4个字"];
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
        return YES;
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat roomnameTFX = self.titleLabel.right;
    CGFloat roomnameTFY = 0;
    CGFloat roomnameTFW = self.width - roomnameTFX - kScaleWidth(16);
    CGFloat roomnameTFH = self.height;
    self.qyParm_roomnameTF.frame = CGRectMake(roomnameTFX, roomnameTFY, roomnameTFW, roomnameTFH);
}

@end
