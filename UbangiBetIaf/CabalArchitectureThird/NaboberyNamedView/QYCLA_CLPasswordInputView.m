
#import "QYCLA_CLPasswordInputView.h"
#import "UIColor+NewTT_CLHex.h"

@implementation CLPasswordInputViewConfigure

+ (instancetype)defaultConfig {
    CLPasswordInputViewConfigure *qyParm_configure = [[CLPasswordInputViewConfigure alloc] init];
    qyParm_configure.qyParm_squareWidth = 50;
    qyParm_configure.qyParm_passwordNum = 6;
    qyParm_configure.pointRadius = 18 * 0.5;
    qyParm_configure.qyParm_spaceMultiple = 5;
    qyParm_configure.qyParm_rectColor = [UIColor colorWithRGBHex:0xb2b2b2];
    qyParm_configure.pointColor = [UIColor blackColor];
    qyParm_configure.qyParm_rectBackgroundColor = [UIColor whiteColor];
    qyParm_configure.backgroundColor = [UIColor whiteColor];
    qyParm_configure.qyParm_threePartyKeyboard = NO;
    qyParm_configure.qyParm_rectRadius = 0;
    return qyParm_configure;
}

@end

@interface QYCLA_CLPasswordInputView ()

@property (nonatomic, strong) CLPasswordInputViewConfigure *qyParm_configure;

@property (nonatomic, strong) NSMutableString *text;

@property (nonatomic, assign) BOOL qyParm_isShow;

@end


@implementation QYCLA_CLPasswordInputView

- (CLPasswordInputViewConfigure *) qyParm_configure{
    if (_qyParm_configure == nil){
        _qyParm_configure = [CLPasswordInputViewConfigure defaultConfig];
    }
    return _qyParm_configure;
}
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.text = [NSMutableString string];
        self.backgroundColor = self.qyParm_configure.backgroundColor;
    }
    return self;
}
- (void)clearText {
    self.text = [NSMutableString string];
    [self setNeedsLayout];
}
- (UIKeyboardType)keyboardType {
    return UIKeyboardTypeNumberPad;
}
- (BOOL)becomeFirstResponder {
    if (!self.qyParm_isShow) {
        if ([self.delegate respondsToSelector:@selector(passwordInputViewBeginInput:)]) {
            [self.delegate passwordInputViewBeginInput:self];
        }
    }
    self.qyParm_isShow = YES;
    return [super becomeFirstResponder];
}
- (BOOL)resignFirstResponder {
    if (self.qyParm_isShow) {
        if ([self.delegate respondsToSelector:@selector(passwordInputViewEndInput:)]) {
            [self.delegate passwordInputViewEndInput:self];
        }
    }
    self.qyParm_isShow = NO;
    return [super resignFirstResponder];
}
- (BOOL)canBecomeFirstResponder {
    return YES;
}
- (BOOL)canResignFirstResponder {
    return YES;
}
- (BOOL)isSecureTextEntry {
    return !self.qyParm_configure.qyParm_threePartyKeyboard;
}
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    if (![self isFirstResponder]) {
        [self becomeFirstResponder];
    }
}
- (void)updateWithConfigure:(void(^)(CLPasswordInputViewConfigure *qyParm_configure))configBlock {
    if (configBlock) {
        configBlock(self.qyParm_configure);
    }
    self.backgroundColor = self.qyParm_configure.backgroundColor;
    [self setNeedsDisplay];
}
- (BOOL)hasText {
    return self.text.length > 0;
}
- (void)insertText:(NSString *)text {
    if (self.text.length < self.qyParm_configure.qyParm_passwordNum) {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:kHMD("0123456789")] invertedSet];

        NSString*filtered = [[text componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];

        BOOL basicTest = [text isEqualToString:filtered];
        if(basicTest) {
            [self.text appendString:text];
            if ([self.delegate respondsToSelector:@selector(passwordInputViewDidChange:)]) {
                [self.delegate passwordInputViewDidChange:self];
            }
            if (self.text.length == self.qyParm_configure.qyParm_passwordNum) {
                if ([self.delegate respondsToSelector:@selector(passwordInputViewCompleteInput:)]) {
                    [self.delegate passwordInputViewCompleteInput:self];
                }
            }
            [self setNeedsDisplay];
        }
    }
}
- (void)deleteBackward {
    if (self.text.length > 0) {
        [self.text deleteCharactersInRange:NSMakeRange(self.text.length - 1, 1)];
        if ([self.delegate respondsToSelector:@selector(passwordInputViewDidChange:)]) {
            [self.delegate passwordInputViewDidChange:self];
        }
    }
    if ([self.delegate respondsToSelector:@selector(passwordInputViewDidDeleteBackward:)]) {
        [self.delegate passwordInputViewDidDeleteBackward:self];
    }
    [self setNeedsDisplay];
}

-(void)layoutSubviews {
    [super layoutSubviews];
    [self setNeedsDisplay];
}

- (void)drawRect:(CGRect)rect {
    CGFloat height = rect.size.height;
    CGFloat width = rect.size.width;
    CGFloat qyParm_squareWidth = MIN(MAX(MIN(height, self.qyParm_configure.qyParm_squareWidth), (self.qyParm_configure.pointRadius * 4)), height);
    CGFloat pointRadius = MIN(self.qyParm_configure.pointRadius, qyParm_squareWidth * 0.5) * 0.8;
    CGFloat middleSpace = (width - self.qyParm_configure.qyParm_passwordNum * qyParm_squareWidth) / (self.qyParm_configure.qyParm_passwordNum - 1 + self.qyParm_configure.qyParm_spaceMultiple * 2);
    CGFloat leftSpace = middleSpace * self.qyParm_configure.qyParm_spaceMultiple;
    CGFloat y = (height - qyParm_squareWidth) * 0.5;
    CGContextRef context = UIGraphicsGetCurrentContext();
    for (NSUInteger i = 0; i < self.qyParm_configure.qyParm_passwordNum; i++) {
        
        UIBezierPath *rectPath = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(leftSpace + i * qyParm_squareWidth + i * middleSpace, y, qyParm_squareWidth, qyParm_squareWidth) cornerRadius:self.qyParm_configure.qyParm_rectRadius];
        
        
        rectPath.lineWidth = 1;
        [self.qyParm_configure.qyParm_rectColor setStroke];
        [rectPath stroke];
        [self.qyParm_configure.qyParm_rectBackgroundColor setFill];
        

    }
    CGContextDrawPath(context, kCGPathFillStroke);
    CGContextSetFillColorWithColor(context, self.qyParm_configure.pointColor.CGColor);
    for (NSUInteger i = 1; i <= self.text.length; i++) {
        CGContextAddArc(context,  leftSpace + i * qyParm_squareWidth + (i - 1) * middleSpace - qyParm_squareWidth * 0.5, y + qyParm_squareWidth * 0.5, pointRadius, 0, M_PI * 2, YES);
        CGContextDrawPath(context, kCGPathFill);
    }
}

@end
