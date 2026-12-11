//

#import "VerCodeInputView.h"

@interface VerCodeInputView()<UITextFieldDelegate>

@property (nonatomic, strong) UIView *contairView;
@property (nonatomic, strong) UITextField *mTextField;
@property (nonatomic, strong) NSMutableArray *viewArr;
@property (nonatomic, strong) NSMutableArray *labelArr;
@property (nonatomic, strong) NSMutableArray *pointlineArr;


@end

@implementation VerCodeInputView


-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self initDefaultValue];
    }
    return self;
}

-(void)initDefaultValue{
    //初始化默认值
    self.maxLenght = 4;
    
    self.borderColor = [UIColor colorWithRed:228/255.0 green:228/255.0 blue:228/255.0 alpha:1];
    self.seleteBorderColor = [UIColor colorWithRed:255/255.0 green:70/255.0 blue:62/255.0 alpha:1];
    self.backgroundColor = [UIColor clearColor];
//    [self beginEdit];
}

-(void)mq_verCodeViewWithMaxLenght{
    //创建输入验证码view
    if (_maxLenght<=0) {
        return;
    }
    if (_contairView) {
        [_contairView removeFromSuperview];
    }
    _contairView  = [UIView new];
    _contairView.backgroundColor = [UIColor clearColor];
    [self addSubview:_contairView];
    [_contairView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(self.mas_height);
        make.centerX.equalTo(self);
        make.centerY.equalTo(self);
    }];
    [_contairView addSubview:self.mTextField];
    //添加mTextField
    [self.mTextField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(_contairView);
    }];
    
    NSInteger width = (kScreenWidth- 76)/self.maxLenght;
    CGFloat padding = 0.0;
    if (kScreenWidth > 430) {
         padding = (CGRectGetWidth(self.frame) -_maxLenght*CGRectGetHeight(self.frame))/_maxLenght;
    }else if (kScreenWidth >= 414 & kScreenWidth <= 430){ // 414(15pro x) 430(15pro max)
        padding = (CGRectGetWidth(self.frame) -_maxLenght*CGRectGetHeight(self.frame))/(_maxLenght - 1);
    }else if (kScreenWidth > 390 & kScreenWidth < 414){
        padding = (CGRectGetWidth(self.frame) -_maxLenght*CGRectGetHeight(self.frame))/(_maxLenght - 2);
    }else if (kScreenWidth <= 390){ // 小手机 390(12)
        padding = (CGRectGetWidth(self.frame) -_maxLenght*CGRectGetHeight(self.frame))/(_maxLenght - 3);
    }
    
    UIView *lastView;
    for (int i=0; i<self.maxLenght; i++) {
        UIView *subView = [UIView new];
        subView.backgroundColor = self.colorBG;
        subView.layer.cornerRadius = 8;
        subView.layer.borderWidth = (1);
        subView.userInteractionEnabled = NO;
        [_contairView addSubview:subView];
        [subView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (lastView) {
                make.left.equalTo(lastView.mas_right).with.offset(padding);
            }else{
                make.left.equalTo(@(0));
            }
            make.centerY.equalTo(self.contairView);
            make.height.equalTo(self.contairView.mas_height);
            
            if (kScreenWidth > 430) {
                make.width.equalTo(@(width-8));
            }else if (kScreenWidth >= 414 & kScreenWidth <= 430){
                make.width.equalTo(@(width-7));
            }else if (kScreenWidth > 390 & kScreenWidth < 414){
                make.width.equalTo(@(width-6));
            }else if (kScreenWidth <= 390){
                make.width.equalTo(@(width-5));
            }
            
        }];
        UILabel *subLabel = [UILabel new];
        subLabel.font = kGlobelMediumFont(16);
        subLabel.textColor = UIColor.blackColor;
        [subView addSubview:subLabel];
        [subLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(subView);
            make.centerY.equalTo(subView);
        }];
        lastView = subView;
        
        UIBezierPath *path = [UIBezierPath bezierPathWithRect:CGRectMake((CGRectGetHeight(self.frame)-2)/2,5,2,(CGRectGetHeight(self.frame)-10))];
        CAShapeLayer *line = [CAShapeLayer layer];
        line.path = path.CGPath;
        
        
        line.fillColor =  self.seleteBorderColor.CGColor;
        [subView.layer addSublayer:line];
        if (i == 0) {//初始化第一个view为选择状态
            [line addAnimation:[self opacityAnimation] forKey:@"kOpacityAnimation"];
            line.hidden = NO;
            subView.layer.borderColor = self.seleteBorderColor.CGColor;
        }else{
            line.hidden = YES;
            subView.layer.borderColor = self.borderColor.CGColor;
        }
        [self.viewArr addObject:subView];
        [self.labelArr addObject:subLabel];
        [self.pointlineArr addObject:line];
    }
    [_contairView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(lastView?lastView.mas_right:@(0));
    }];
}

#pragma mark - mTextField

-(void)beginEdit{
    [self.mTextField becomeFirstResponder];
}

-(void)endEdit{
    [self.mTextField resignFirstResponder];
}


-(void)textFieldDidChange:(UITextField *)textField{
    
    NSString *verStr = textField.text;
    //有空格去掉空格
    verStr = [verStr stringByReplacingOccurrencesOfString:@" " withString:@""];
    if (verStr.length >= _maxLenght) {
        verStr = [verStr substringToIndex:_maxLenght];
        [self endEdit];
    }
    textField.text = verStr;

    if (self.block) {
        //将textView的值传出去
        self.block(verStr);
    }

    for (int i= 0; i < self.viewArr.count; i++) {
        //以text为中介区分
        UILabel *label = self.labelArr[i];
        if (i<verStr.length) {
            [self changeViewLayerIndex:i pointHidden:YES];
//            if (self.textView.isSecureTextEntry) {
//                label.text = @"·";
//            }else {
                label.text = [verStr substringWithRange:NSMakeRange(i, 1)];
//            }

        }else if (i == verStr.length){
            [self changeViewLayerIndex:i pointHidden:NO];
            label.text = @"";
        }else{
            
            
            [self changeViewLayerIndex:i pointHidden:i==verStr.length?NO:YES];
            if (!verStr&&verStr.length==0) {//textView的text为空的时候
                [self changeViewLayerIndex:0 pointHidden:NO];
            }
            label.text = @"";
        }
    }
}
- (void)changeViewLayerIndex:(NSInteger)index pointHidden:(BOOL)hidden{
    
    UIView *view = self.viewArr[index];
    view.layer.borderColor = hidden ?self.borderColor.CGColor:self.seleteBorderColor.CGColor;
    CAShapeLayer *line =self.pointlineArr[index];
    if (hidden) {
        [line removeAnimationForKey:@"kOpacityAnimation"];
    }else{
        [line addAnimation:[self opacityAnimation] forKey:@"kOpacityAnimation"];
    }
    line.hidden = hidden;

}

- (CABasicAnimation *)opacityAnimation {
    CABasicAnimation *opacityAnimation = [CABasicAnimation animationWithKeyPath:@"opacity"];
    opacityAnimation.fromValue = @(1.0);
    opacityAnimation.toValue = @(0.0);
    opacityAnimation.duration = 0.9;
    opacityAnimation.repeatCount = HUGE_VALF;
    opacityAnimation.removedOnCompletion = YES;
    opacityAnimation.fillMode = kCAFillModeForwards;
    opacityAnimation.timingFunction=[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseIn];
    return opacityAnimation;
}


#pragma mark --setter&&getter

-(void)setMaxLenght:(NSInteger)maxLenght{
    _maxLenght = maxLenght;
}

-(void)setKeyBoardType:(UIKeyboardType)keyBoardType{
    _keyBoardType = keyBoardType;
    self.mTextField.keyboardType = keyBoardType;
}

-(void)setBorderColor:(UIColor *)borderColor{
    _borderColor = borderColor;
}

-(void)setSeleteBorderColor:(UIColor *)seleteBorderColor{
    _seleteBorderColor = seleteBorderColor;
}

- (void)setSecureTextEntry:(BOOL)secureTextEntry{
    _secureTextEntry = secureTextEntry;
    self.mTextField.secureTextEntry = secureTextEntry;
}

-(UITextField *)mTextField{
    if (!_mTextField) {
        _mTextField = [UITextField new];
        _mTextField.tintColor = [UIColor clearColor];
        _mTextField.backgroundColor = [UIColor clearColor];
        _mTextField.textColor = [UIColor clearColor];
        _mTextField.font = kGlobelMediumFont(16);
        _mTextField.delegate = self;
        _mTextField.keyboardType = UIKeyboardTypeDefault;
        [_mTextField addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    }
    return _mTextField;
}

-(NSMutableArray *)pointlineArr{
    if (!_pointlineArr) {
        _pointlineArr = [NSMutableArray new];
    }
    return _pointlineArr;
}
-(NSMutableArray *)viewArr{
    if (!_viewArr) {
        _viewArr = [NSMutableArray new];
    }
    return _viewArr;
}
-(NSMutableArray *)labelArr{
    if (!_labelArr) {
        _labelArr = [NSMutableArray new];
    }
    return _labelArr;
}


@end
