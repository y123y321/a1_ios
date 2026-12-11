#define MAX_LIMIT 6
#import "QYCLA_InputAlertView.h"


@interface YZEInputAlertButton : UIButton

@property (nonatomic, copy) void (^qyParm_buttonHandler)(YZEInputAlertButton *button);

+ (instancetype)czh_alertbuttonWithTitle:(NSString *)title titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont backgroundColor:(UIColor *)backgroundColor qyParm_buttonHandler:(void (^)(YZEInputAlertButton *button))qyParm_buttonHandler;

@end


@implementation YZEInputAlertButton

+ (instancetype)czh_alertbuttonWithTitle:(NSString *)title titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont backgroundColor:(UIColor *)backgroundColor qyParm_buttonHandler:(void (^)(YZEInputAlertButton *))qyParm_buttonHandler {
    
    return [[YZEInputAlertButton alloc] initWithTitle:title titleColor:titleColor titleFont:titleFont backgroundColor:backgroundColor qyParm_buttonHandler:qyParm_buttonHandler];
    
}

- (instancetype)initWithTitle:(NSString *)title titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont backgroundColor:(UIColor *)backgroundColor qyParm_buttonHandler:(void (^)(YZEInputAlertButton *))qyParm_buttonHandler {
    
    if (self = [super init]) {
        
        [self setTitle:title forState:UIControlStateNormal];
        [self setTitleColor:titleColor forState:UIControlStateNormal];
        self.titleLabel.font = titleFont;
        self.backgroundColor = backgroundColor;
        
        self.qyParm_buttonHandler = qyParm_buttonHandler;
        
        [self addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
        
    }
    return self;
}

- (void)buttonClick {
    
    if (self.qyParm_buttonHandler) {
        self.qyParm_buttonHandler(self);
    }
}

@end

@implementation YZEInputAlertItem




+ (instancetype)qyFunc_itemWithTitle:(NSString *)title handler:(void (^)(YZEInputAlertItem *item))handler {
    return [self qyFunc_itemWithTitle:title titleFont:kGlobelMediumFont(14) titleColor:kTitleColor666 backgroundColor:kColor(0xffffff) handler:handler];
}

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title titleColor:(UIColor *)titleColor handler:(void (^)(YZEInputAlertItem *item))handler {
    return [self qyFunc_itemWithTitle:title titleFont:kGlobelMediumFont(14) titleColor:titleColor backgroundColor:kColor(0xffffff) handler:handler];
}



+ (instancetype)qyFunc_itemWithTitle:(NSString *)title titleFont:(UIFont *)titleFont titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor handler:(void (^)(YZEInputAlertItem *item))handler {
    return [[self alloc] initWithTitle:title titleFont:titleFont titleColor:titleColor backgroundColor:backgroundColor handler:handler];
    }

- (instancetype)initWithTitle:(NSString *)title titleFont:(UIFont *)titleFont titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor handler:(void (^)(YZEInputAlertItem *item))handler {
        
        if (self = [super init]) {
            self.title = title;
            self.titleFont = titleFont;
            self.titleColor = titleColor;
            self.backgroundColor = backgroundColor;
            self.handler = handler;
        }
        
        return self;
    }
    
@end

@interface QYCLA_InputAlertView ()<UITextFieldDelegate>



@property (nonatomic, strong) NSMutableArray *qyParm_cancelItemArray;
@property (nonatomic, strong) NSMutableArray *qyParm_itemArray;



@property (nonatomic, weak) UIView *qyParm_wholeContainerView;



@property (nonatomic, weak) UILabel *titleLabel;



@property (nonatomic, weak) UILabel *messageLabel;
@property (nonatomic, weak) UITextField *qyParm_inputTF;



@property (nonatomic, weak) UIView *qyParm_buttonContainerView;
@end

@implementation QYCLA_InputAlertView


- (NSMutableArray *)qyParm_itemArray {
    if (!_qyParm_itemArray) {
        _qyParm_itemArray = [NSMutableArray array];
    }
    return _qyParm_itemArray;
}

- (NSMutableArray *)qyParm_cancelItemArray {
    if (!_qyParm_cancelItemArray) {
        _qyParm_cancelItemArray = [NSMutableArray array];
    }
    return _qyParm_cancelItemArray;
}

+ (void)initialize {
    if (self != [QYCLA_InputAlertView class]) return;
    
    QYCLA_InputAlertView *appearance = [self appearance];
    appearance.viewBackgroundColor = kColor(0xffffff);
    appearance.titleColor = kTitleColor222;
    appearance.messageColor = kTitleColor666;
    appearance.titleFont = kGlobelMediumFont(14);
    appearance.messageFont = kGlobelMediumFont(12);

    
}

+ (instancetype)qyFunc_alertViewWithTitle:(NSString *)title message:(NSString *)message qyParm_placeHolder:(NSString *)qyParm_placeHolder {
    return [[self alloc] initWithTitle:title message:message qyParm_placeHolder:qyParm_placeHolder];
}

- (instancetype)initWithTitle:(NSString *)title message:(NSString *)message qyParm_placeHolder:(NSString *)qyParm_placeHolder {
    
    if (self = [super init]) {
        
        self.frame = CGRectMake(0, 0, kWidth, kHeight);
        
        self.title = title;
        self.message = message;
        self.qyParm_placeHolder = qyParm_placeHolder;
    
        
        [self czh_setUpView];
        
        [self czh_addObserver];
    }
    
    return self;
}

- (void)czh_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
    
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}


- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    
    
    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.qyParm_wholeContainerView.top = (self.height - self.qyParm_wholeContainerView.height) * 0.5;
            
        } else {
            self.qyParm_wholeContainerView.bottom = qyParm_keyboardY - kScaleWidth(40);
        }
    }];
    
}


- (void)czh_setUpView {
    
    UIView *qyParm_wholeContainerView = [[UIView alloc] init];
    qyParm_wholeContainerView.backgroundColor = [UIColor clearColor];
    [self addSubview:qyParm_wholeContainerView];
    self.qyParm_wholeContainerView = qyParm_wholeContainerView;
    
    
    UIView *qyParm_buttonContainerView = [[UIView alloc] init];
    qyParm_buttonContainerView.backgroundColor = self.viewBackgroundColor;
    [qyParm_wholeContainerView addSubview:qyParm_buttonContainerView];
    self.qyParm_buttonContainerView = qyParm_buttonContainerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = self.titleColor;
    titleLabel.text = self.title;
    titleLabel.font = self.titleFont;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.numberOfLines = 0;
    [qyParm_buttonContainerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *messageLabel = [[UILabel alloc] init];
    messageLabel.text = self.message;
    messageLabel.textColor = self.messageColor;
    messageLabel.font = self.messageFont;
    messageLabel.numberOfLines = 0;
    messageLabel.textAlignment = NSTextAlignmentCenter;
    [qyParm_buttonContainerView addSubview:messageLabel];
    self.messageLabel = messageLabel;
    
    UITextField *qyParm_inputTF = [[UITextField alloc] init];
    qyParm_inputTF.font = kGlobelMediumFont(12);
    qyParm_inputTF.textColor = kTitleColor666;
    qyParm_inputTF.layer.masksToBounds = YES;
    qyParm_inputTF.layer.cornerRadius = kScaleWidth(3);
    qyParm_inputTF.layer.borderWidth = 1;
    qyParm_inputTF.layer.borderColor = kColor(0xF0F0F0).CGColor;
    qyParm_inputTF.placeholder = self.qyParm_placeHolder;
    qyParm_inputTF.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 0)];
    qyParm_inputTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_inputTF.rightView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 0)];
    qyParm_inputTF.rightViewMode = UITextFieldViewModeAlways;
    qyParm_inputTF.keyboardType = UIKeyboardTypeNumberPad;
    [qyParm_inputTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    qyParm_inputTF.delegate = self;
    [qyParm_buttonContainerView addSubview:qyParm_inputTF];
    self.qyParm_inputTF = qyParm_inputTF;
    
}

- (void)setTitleColor:(UIColor *)titleColor {
    _titleColor = titleColor;
    self.titleLabel.textColor = titleColor;
}

- (void)setTitleFont:(UIFont *)titleFont {
    _titleFont = titleFont;
    self.titleLabel.font = titleFont;
}

- (void)setMessageColor:(UIColor *)messageColor {
    _messageColor = messageColor;
    self.messageLabel.textColor = messageColor;
}

- (void)setMessageFont:(UIFont *)messageFont {
    _messageFont = messageFont;
    self.messageLabel.font = messageFont;
}

- (void)setViewBackgroundColor:(UIColor *)viewBackgroundColor {
    _viewBackgroundColor = viewBackgroundColor;
    self.qyParm_buttonContainerView.backgroundColor = viewBackgroundColor;
}

- (void)setQyParm_placeHolder:(NSString *)qyParm_placeHolder {
    _qyParm_placeHolder = qyParm_placeHolder;
    
    self.qyParm_inputTF.placeholder = qyParm_placeHolder;
}

- (void)qyFunc_addAlertItem:(YZEInputAlertItem *)alertItem {
    
    [self.qyParm_itemArray addObject:alertItem];
}

- (void)qyFunc_showView {
    

    
    if (self.title.length <= 0 && self.message.length <= 0 && self.qyParm_itemArray.count <=0 && self.qyParm_cancelItemArray.count <=0) {
        
        kLog(@"please add a title or a message or a item");
        
        return;
    }
    
    [self czh_calculateFrame];
    
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_wholeContainerView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.qyParm_wholeContainerView.alpha = 1;
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = [UIColor clearColor];
        
        self.qyParm_wholeContainerView.alpha = 0;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)czh_calculateFrame {
    
    CGFloat marginWidth = kScaleWidth(30);
    CGFloat marginHeight = kScaleWidth(20);
    
    CGFloat wholeContainerViewY = 0;
    CGFloat wholeContainerViewW = kScaleWidth(270);
    CGFloat wholeContainerViewX = (self.width - wholeContainerViewW) * 0.5;
    CGFloat wholeContainerViewH = 0;
    
    
    CGFloat buttonContainerViewX = 0;
    CGFloat buttonContainerViewY = 0;
    CGFloat buttonContainerViewW = wholeContainerViewW;
    CGFloat buttonContainerViewH = 0;
    
    
    CGFloat titleLabelX = marginWidth;
    CGFloat titleLabelY = marginHeight;
    CGFloat titleLabelW = wholeContainerViewW - titleLabelX * 2;
    CGSize qyParm_titleLabelSize = [_titleLabel.text qyFunc_sizeWithFont:_titleLabel.font maxW:titleLabelW];
    CGFloat titleLabelH = qyParm_titleLabelSize.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    if (_titleLabel.text.length > 0) {
        
        if (_messageLabel.text.length > 0) {
            buttonContainerViewH = CGRectGetMaxY(self.titleLabel.frame) + marginHeight;
        } else {
            buttonContainerViewH = CGRectGetMaxY(self.titleLabel.frame) + marginHeight;
        }
        
    } else {
        
        if (_messageLabel.text.length > 0) {
            buttonContainerViewH = marginHeight;
        } else {
            buttonContainerViewH = 0;
        }
        
    }
    
    
    CGFloat messageLabelX = marginWidth;
    CGFloat messageLabelY = buttonContainerViewH;
    CGFloat messageLabelW = wholeContainerViewW - messageLabelX * 2;
    CGSize messageLabelSize = [_messageLabel.text qyFunc_sizeWithFont:_messageLabel.font maxW:titleLabelW];
    CGFloat messageLabelH = messageLabelSize.height;
    self.messageLabel.frame = CGRectMake(messageLabelX, messageLabelY, messageLabelW, messageLabelH);
    
    if (_messageLabel.text.length > 0) {
        
        buttonContainerViewH = CGRectGetMaxY(self.messageLabel.frame) + marginHeight;
        
    } else {
        
        buttonContainerViewH = buttonContainerViewH + 0;
        
    }
    
    CGFloat inputTFX = kScaleWidth(20);
    CGFloat inputTFY = buttonContainerViewH;
    CGFloat inputTFW = wholeContainerViewW - inputTFX * 2;
    CGFloat inputTFH = kScaleWidth(40);
    self.qyParm_inputTF.frame = CGRectMake(inputTFX, inputTFY, inputTFW, inputTFH);
    
    buttonContainerViewH = CGRectGetMaxY(self.qyParm_inputTF.frame) + marginHeight;
    
    if (self.qyParm_itemArray.count > 0) {
        
        CALayer *qyParm_firstLine = [CALayer layer];
        qyParm_firstLine.backgroundColor = kLineColor.CGColor;
        [_qyParm_buttonContainerView.layer addSublayer:qyParm_firstLine];
        
        CGFloat firstLineX = 0;
        CGFloat firstLineY = buttonContainerViewH;
        CGFloat firstLineW = buttonContainerViewW;
        CGFloat firstLineH = 0.5;
        qyParm_firstLine.frame = CGRectMake(firstLineX, firstLineY, firstLineW, firstLineH);
        
        buttonContainerViewH = CGRectGetMaxY(qyParm_firstLine.frame);
        
        NSInteger qyParm_itemCount = self.qyParm_itemArray.count;
        
        CGFloat buttonHeight = kScaleWidth(45);
        CGFloat lineHeight = 0.5;
        
        for (NSInteger i = 0; i < qyParm_itemCount; i++) {
            
            YZEInputAlertItem *item = self.qyParm_itemArray[i];
            
            CGFloat buttonX = 0;
            CGFloat buttonY = 0;
            CGFloat buttonW = 0;
            CGFloat buttonH = buttonHeight;
            
            kWeakObj(self);
            YZEInputAlertButton *button = [YZEInputAlertButton czh_alertbuttonWithTitle:item.title titleColor:item.titleColor titleFont:item.titleFont backgroundColor:item.backgroundColor qyParm_buttonHandler:^(YZEInputAlertButton *button) {
                kStrongObj(self);
                item.text = self.qyParm_inputTF.text;
                if (item.handler) {
                    item.handler(item);
                }
                [self qyFunc_hideView];
                
            }];
            
            if (qyParm_itemCount == 2) {
                
                buttonW = buttonContainerViewW * 1.0 / 2;
                buttonX = buttonW * i;
                buttonY = buttonContainerViewH;
                
            } else {
                
                buttonY = buttonContainerViewH + buttonH * i;
                buttonX = 0;
                buttonW = buttonContainerViewW;
                
            }
            
            CGRect buttonF = CGRectMake(buttonX, buttonY, buttonW, buttonH);
            
            button.frame = buttonF;
            
            [_qyParm_buttonContainerView addSubview:button];
            
            if (qyParm_itemCount == 2) {
                if (i != qyParm_itemCount - 1) {
                    CALayer *line = [CALayer layer];
                    line.backgroundColor = kLineColor.CGColor;
                    [_qyParm_buttonContainerView.layer addSublayer:line];
                    
                    CGFloat lineW = 0.5;
                    CGFloat lineX = buttonW * (i + 1) - lineW *0.5;
                    CGFloat lineY = buttonY;
                    CGFloat lineH = buttonH;
                    line.frame = CGRectMake(lineX, lineY, lineW, lineH);
                }
                
            } else {
                
                if (i != qyParm_itemCount - 1) {
                    CALayer *line = [CALayer layer];
                    line.backgroundColor = kLineColor.CGColor;
                    [_qyParm_buttonContainerView.layer addSublayer:line];
                    
                    CGFloat lineW = buttonContainerViewW;
                    CGFloat lineX = 0;
                    CGFloat lineH = lineHeight;
                    CGFloat lineY = buttonY + buttonH - lineH;
                    line.frame = CGRectMake(lineX, lineY, lineW, lineH);
                }
                
            }
            
        }
        
        if (qyParm_itemCount == 2) {
            buttonContainerViewH = buttonContainerViewH + buttonHeight;
        } else {
            buttonContainerViewH = buttonContainerViewH + (qyParm_itemCount * (buttonHeight + lineHeight) - lineHeight);
        }
        
        wholeContainerViewH = buttonContainerViewH;
        
    } else {
        wholeContainerViewH = buttonContainerViewH;
    }
    
    
    _qyParm_buttonContainerView.frame = CGRectMake(buttonContainerViewX, buttonContainerViewY, buttonContainerViewW, buttonContainerViewH);
    
    _qyParm_buttonContainerView.layer.cornerRadius = kScaleWidth(8);
    _qyParm_buttonContainerView.layer.masksToBounds = YES;
    
    wholeContainerViewY = (self.height - wholeContainerViewH) * 0.5;
    _qyParm_wholeContainerView.frame = CGRectMake(wholeContainerViewX, wholeContainerViewY, wholeContainerViewW, wholeContainerViewH);
}


- (void)textFieldDidChange:(UITextField *)textField {

    if (textField == self.qyParm_inputTF) {

        if (textField.text.length > MAX_LIMIT) {
            [Toast showTipsViewWithString:@"密码大于6位长度"];
            textField.text = [textField.text substringWithRange:NSMakeRange(0, MAX_LIMIT)];
        }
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


@end

 








