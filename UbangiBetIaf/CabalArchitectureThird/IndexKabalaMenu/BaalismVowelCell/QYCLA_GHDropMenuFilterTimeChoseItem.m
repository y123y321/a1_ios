
#import "QYCLA_GHDropMenuFilterTimeChoseItem.h"
#import "GHDropMenuModel.h"

@interface QYCLA_GHDropMenuFilterTimeChoseItem()<UITextFieldDelegate>
@property (nonatomic , strong)UITextField *qyParm_leftTextField;
@property (nonatomic , strong)UITextField *qyParm_rightTextField;
@property (nonatomic , strong)UIView *line;

@end
@implementation QYCLA_GHDropMenuFilterTimeChoseItem

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.qyParm_leftTextField.text = qyParm_dropMenuModel.beginTime;
    self.qyParm_rightTextField.text = qyParm_dropMenuModel.endTime;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuFilterTimeChoseItem:type:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuFilterTimeChoseItem:self type:textField.tag qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
    return NO;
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
        _qyParm_rightTextField.placeholder = @"请输入结束日期";
        _qyParm_rightTextField.keyboardType = UIKeyboardTypeNumberPad;
        _qyParm_rightTextField.tintColor = [UIColor orangeColor];
        _qyParm_rightTextField.delegate = self;
        _qyParm_rightTextField.tag = GHDropMenuFilterTimeChoseItemTypeEndTime;
    }
    return _qyParm_rightTextField;
}

- (UITextField *)qyParm_leftTextField {
    if (_qyParm_leftTextField == nil) {
        _qyParm_leftTextField = [[UITextField alloc]init];
        _qyParm_leftTextField.layer.cornerRadius = 10;
        _qyParm_leftTextField.tag = GHDropMenuFilterTimeChoseItemTypeBeginTime;
        _qyParm_leftTextField.layer.masksToBounds = YES;
        _qyParm_leftTextField.layer.borderWidth = 0.5;
        _qyParm_leftTextField.layer.borderColor = [UIColor lightGrayColor].CGColor;
        _qyParm_leftTextField.textAlignment = NSTextAlignmentCenter;
        _qyParm_leftTextField.font = [UIFont systemFontOfSize:13];
        _qyParm_leftTextField.textColor = [UIColor darkGrayColor];
        _qyParm_leftTextField.placeholder = @"请输入开始日期";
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
