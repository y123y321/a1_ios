
#import "QYCLA_TFCursorView.h"


@interface QYCLA_TFCursorView ()

@property (nonatomic, assign) NSInteger itemCount;

@property (nonatomic, assign) CGFloat itemMargin;

@property (nonatomic, weak) UITextField *textField;

@property (nonatomic, weak) UIControl *maskView;

@property (nonatomic, strong) NSMutableArray<HWCursorLabel *> *labels;

@property (nonatomic, strong) NSMutableArray<UIView *> *lines;

@property (nonatomic, weak) HWCursorLabel *currentLabel;

@end

@implementation QYCLA_TFCursorView

- (instancetype)initWithCount:(NSInteger)count margin:(CGFloat)margin
{
    if (self = [super init]) {
        
        self.itemCount = count;
        self.itemMargin = margin;
        
        [self configTextField];
    }
    return self;
}

- (void)configTextField
{
    self.backgroundColor = [UIColor clearColor];
    
    self.labels = @[].mutableCopy;
    self.lines = @[].mutableCopy;
    UIImage *bgImg = [UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kBackgroundColor;
        corner.radius = QQRadiusMakeSame(kScaleWidth(12));
    } size:CGSizeMake(kScaleWidth(44), kScaleWidth(58))];
    
    UITextField *textField = [[UITextField alloc] init];
    textField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    textField.keyboardType = UIKeyboardTypeNumberPad;
    [textField addTarget:self action:@selector(tfEditingChanged:) forControlEvents:(UIControlEventEditingChanged)];
    [textField addTarget:self action:@selector(tfEditingEnd:) forControlEvents:(UIControlEventEditingDidEnd)];
    textField.hidden = true;
    
    
    [self addSubview:textField];
    self.textField = textField;
    
    UIButton *maskView = [UIButton new];
    maskView.backgroundColor = [UIColor clearColor];
    [maskView addTarget:self action:@selector(clickMaskView) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:maskView];
    self.maskView = maskView;
    
    for (NSInteger i = 0; i < self.itemCount; i++)
    {
        UIImageView *line = [[UIImageView alloc] initWithImage:bgImg];
        [self addSubview:line];
        [self.lines addObject:line];
    }
    for (NSInteger i = 0; i < self.itemCount; i++)
    {
        HWCursorLabel *label = [HWCursorLabel new];
        label.textAlignment = NSTextAlignmentCenter;
        label.textColor = kTitleColor222;
        label.font = kGlobelMediumFont(20);
        [self addSubview:label];
        [self.labels addObject:label];
    }
}


- (void)layoutSubviews
{
    [super layoutSubviews];
    
    if (self.labels.count != self.itemCount) return;
    
    CGFloat temp = self.bounds.size.width - (self.itemMargin * (self.itemCount - 1));
    CGFloat w = temp / self.itemCount;
    CGFloat x = 0;
    
    for (NSInteger i = 0; i < self.labels.count; i++)
    {
        x = i * (w + self.itemMargin);
        
        UILabel *label = self.labels[i];
        label.frame = CGRectMake(x, 0, w, self.bounds.size.height);
        
        UIView *line = self.lines[i];
        line.center = label.center;
    }
    
    self.textField.frame = self.bounds;
    self.maskView.frame = self.bounds;
}

- (void)tfEditingChanged:(UITextField *)textField
{
    if (textField.text.length > self.itemCount) {
        textField.text = [textField.text substringWithRange:NSMakeRange(0, self.itemCount)];
    }
    
    for (int i = 0; i < self.itemCount; i++)
    {
        UILabel *label = [self.labels objectAtIndex:i];
        
        if (i < textField.text.length) {
            label.text = [textField.text substringWithRange:NSMakeRange(i, 1)];
        } else {
            label.text = nil;
        }
    }
    
    [self cursor];
    
    if (textField.text.length >= self.itemCount) {
        [self.currentLabel stopAnimating];
        [textField resignFirstResponder];
        
        [[self class]cancelPreviousPerformRequestsWithTarget:self];
        [self performSelector:@selector(backCode) afterDelay:0.2];
    }
}
- (void)backCode {
    if (self.enterEnd) {
        self.enterEnd(self.code);
    }
}

- (void)tfEditingEnd:(UITextField *)textField{
    [self.currentLabel stopAnimating];
}
- (void)clickMaskView
{
    [self.textField becomeFirstResponder];
    [self cursor];
}

- (BOOL)endEditing:(BOOL)force
{
    [self.textField endEditing:force];
    [self.currentLabel stopAnimating];
    return [super endEditing:force];
}

- (void)cursor
{
    [self.currentLabel stopAnimating];
    
    NSInteger index = self.code.length;
    if (index < 0) index = 0;
    if (index >= self.labels.count) index = self.labels.count - 1;
    
    HWCursorLabel *label = [self.labels objectAtIndex:index];
    
    [label startAnimating];
    self.currentLabel = label;
}

- (NSString *)code
{
    return self.textField.text;
}


@end


@implementation HWCursorLabel

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView
{
    UIView *cursorView = [[UIView alloc] init];
    cursorView.backgroundColor = [UIColor blueColor];
    cursorView.alpha = 0;
    [self addSubview:cursorView];
    _cursorView = cursorView;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    
    CGFloat h = 30;
    CGFloat w = 2;
    CGFloat x = self.bounds.size.width * 0.5;
    CGFloat y = self.bounds.size.height * 0.5;
    self.cursorView.frame = CGRectMake(0, 0, w, h);
    self.cursorView.center = CGPointMake(x, y);
}

- (void)startAnimating
{
    if (self.text.length > 0) return;
    

    
    CAKeyframeAnimation *oa = [CAKeyframeAnimation animation];
    oa.keyPath = kHMD("opacity");

    oa.values = @[@0, @1, @0];

    oa.duration = 1;
    oa.repeatCount = MAXFLOAT;
    oa.removedOnCompletion = NO;
    oa.fillMode = kCAFillModeForwards;
    oa.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseIn];
    
    
    [self.cursorView.layer addAnimation:oa forKey:kHMD("opacity")];

}

- (void)stopAnimating
{
    [self.cursorView.layer removeAnimationForKey:kHMD("opacity")];

}

@end
