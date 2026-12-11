
#import "QYCLA_GHDropMenuFilterInputItem.h"
#import "GHDropMenuModel.h"

@interface QYCLA_GHDropMenuFilterInputItem()<UITextFieldDelegate>
@property (nonatomic , strong)UITextField *qyParm_leftTextField;
@property (nonatomic , strong)UITextField *qyParm_rightTextField;
@property (nonatomic , strong)UIView *line;



@property (nonatomic , assign) BOOL qyParm_isHavePoint;
@end
@implementation QYCLA_GHDropMenuFilterInputItem

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.qyParm_leftTextField.text = qyParm_dropMenuModel.minPrice;
    self.qyParm_rightTextField.text = qyParm_dropMenuModel.maxPrice;
}
- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
        [self configuration];
    }
    return self;
}
- (void)configuration {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textChange:) name:UITextFieldTextDidChangeNotification object:self.qyParm_leftTextField];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textChange:) name:UITextFieldTextDidChangeNotification object:self.qyParm_rightTextField];
}

- (void)textChange: (NSNotification *)noti {
    
    if (self.qyParm_leftTextField.text.length) {
        self.qyParm_dropMenuModel.minPrice = self.qyParm_leftTextField.text;
    }
    if (self.qyParm_rightTextField.text.length) {
        self.qyParm_dropMenuModel.maxPrice = self.qyParm_rightTextField.text;
    }
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuFilterInputItem:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuFilterInputItem:self qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    if ([textField.text rangeOfString:@"."].location == NSNotFound) {

        self.qyParm_isHavePoint = NO;
    }
    if ([string length] > 0) {
        unichar single = [string characterAtIndex:0];
        if ((single >= '0' && single <= '9') || single == '.') {
            if([textField.text length] == 0){
                if(single == '.') {
                    [textField.text stringByReplacingCharactersInRange:range withString:@""];

                    return NO;
                }
                
            }

            if (single == '.') {
                if(!self.qyParm_isHavePoint)
                {
                    self.qyParm_isHavePoint = YES;
                    return YES;
                }else{
                    [textField.text stringByReplacingCharactersInRange:range withString:@""];

                    return NO;
                }
            }else{
                if (self.qyParm_isHavePoint) {
                    NSRange ran = [textField.text rangeOfString:@"."];

                    if (range.location - ran.location <= 2) {
                        return YES;
                    } else{
                        return NO;
                    }
                }else{
                    return YES;
                }
            }
        } else { 
            [textField.text stringByReplacingCharactersInRange:range withString:@""];

            return NO;
        }
    } else {
        return YES;
    }
}
- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (textField.text.length >= 2) {
        NSString *first = [textField.text substringToIndex:1];
        


        if ([first isEqualToString:@"0"] && ![textField.text containsString:@"."]) {

            textField.text = [textField.text substringFromIndex:1];
        }
        


        if ([first isEqualToString:@"0"] && [textField.text containsString:@"."]) {

            if([textField.text rangeOfString:@"."].location != NSNotFound) {

                NSRange range;
                range = [textField.text rangeOfString:@"."];

                


                if (range.location == 1) {
                    
                    


                } else if (range.location != 1) {
                    textField.text = nil;
                }
            } else {
            }
        }
    }
    if (self.qyParm_leftTextField.text.length) {
        self.qyParm_dropMenuModel.minPrice = self.qyParm_leftTextField.text;
    }
    if (self.qyParm_rightTextField.text.length) {
        self.qyParm_dropMenuModel.maxPrice = self.qyParm_rightTextField.text;
    }
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuFilterEndInputItem:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuFilterEndInputItem:self qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
}
- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}
- (void)setupUI {
    [self addSubview:self.qyParm_leftTextField];
    [self addSubview:self.line];
    [self addSubview:self.qyParm_rightTextField];
    
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = (self.frame.size.width - 2 * 10 - 10) / 2;
    self.qyParm_leftTextField.frame = CGRectMake(0, 0, width, self.frame.size.height);
    self.line.frame = CGRectMake(width + 10, (self.frame.size.height - 1) * 0.5, 10, 1);
    self.qyParm_rightTextField.frame = CGRectMake(self.line.frame.origin.x+ self.line.frame.size.width + 10, 0, width, self.frame.size.height);
}
- (UITextField *)qyParm_rightTextField {
    if (_qyParm_rightTextField == nil) {
        _qyParm_rightTextField = [[UITextField alloc]init];
        _qyParm_rightTextField.layer.cornerRadius = 10;
        _qyParm_rightTextField.layer.masksToBounds = YES;
        _qyParm_rightTextField.layer.borderWidth = 0.5;
        _qyParm_rightTextField.layer.borderColor = [UIColor lightGrayColor].CGColor;
        _qyParm_rightTextField.textAlignment = NSTextAlignmentCenter;
        _qyParm_rightTextField.font = [UIFont systemFontOfSize:13];
        _qyParm_rightTextField.textColor = [UIColor darkGrayColor];
        _qyParm_rightTextField.placeholder = @"请输入最高价";
        _qyParm_rightTextField.keyboardType = UIKeyboardTypeNumberPad;
        _qyParm_rightTextField.tintColor = [UIColor orangeColor];
        _qyParm_rightTextField.delegate = self;
    }
    return _qyParm_rightTextField;
}
- (UITextField *)qyParm_leftTextField {
    if (_qyParm_leftTextField == nil) {
        _qyParm_leftTextField = [[UITextField alloc]init];
        _qyParm_leftTextField.layer.cornerRadius = 10;
        _qyParm_leftTextField.layer.masksToBounds = YES;
        _qyParm_leftTextField.layer.borderWidth = 0.5;
        _qyParm_leftTextField.layer.borderColor = [UIColor lightGrayColor].CGColor;
        _qyParm_leftTextField.textAlignment = NSTextAlignmentCenter;
        _qyParm_leftTextField.font = [UIFont systemFontOfSize:13];
        _qyParm_leftTextField.textColor = [UIColor darkGrayColor];
        _qyParm_leftTextField.placeholder = @"请输入最低价";
        _qyParm_leftTextField.keyboardType = UIKeyboardTypeNumberPad;
        _qyParm_leftTextField.tintColor = [UIColor orangeColor];
        _qyParm_leftTextField.delegate = self;
    }
    return _qyParm_leftTextField;
}
- (UIView *)line {
    if (_line == nil) {
        _line = [[UIView alloc]init];
        _line.backgroundColor = [UIColor darkGrayColor];
        _line.alpha = 0.5;
    }
    return _line;
}
@end
