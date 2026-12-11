
#import "Toast.h"
#import "AppDelegate.h"
#import <LEEAlert.h>



CG_INLINE CGFloat
removeFloatMin(CGFloat floatValue) {
    return floatValue == CGFLOAT_MIN ? 0 : floatValue;
}




CG_INLINE CGFloat
flatSpecificScale(CGFloat floatValue, CGFloat scale) {
    floatValue = removeFloatMin(floatValue);
    scale = scale ?: ([[UIScreen mainScreen] scale]);
    CGFloat flattedValue = ceil(floatValue * scale) / scale;
    return flattedValue;
}




CG_INLINE CGFloat
flat(CGFloat floatValue) {
    return flatSpecificScale(floatValue, 0);
}



CG_INLINE BOOL
CGRectIsNaN(CGRect rect) {
    return isnan(rect.origin.x) || isnan(rect.origin.y) || isnan(rect.size.width) || isnan(rect.size.height);
}

CG_INLINE BOOL
CGRectIsInf(CGRect rect) {
    return isinf(rect.origin.x) || isinf(rect.origin.y) || isinf(rect.size.width) || isinf(rect.size.height);
}

CG_INLINE CGRect
CGRectFlatted(CGRect rect) {
    return CGRectMake(flat(rect.origin.x), flat(rect.origin.y), flat(rect.size.width), flat(rect.size.height));
}

CG_INLINE BOOL
CGRectIsValidated(CGRect rect) {
    return !CGRectIsNull(rect) && !CGRectIsInfinite(rect) && !CGRectIsNaN(rect) && !CGRectIsInf(rect);
}





@interface Toast ()

@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIView *qyParm_tipsBottomView;

@property (nonatomic, assign) CGFloat qyParm_durationTime;

@property (nonatomic, strong) dispatch_source_t timer;

@property (nonatomic, assign) CGFloat y;

@property (nonatomic, assign) BOOL qyParm_canClick;

@end

@implementation Toast

+ (instancetype)tipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime withView:(UIView *)view enableClick:(BOOL)enableClick y:(CGFloat)y{
    static Toast *_qyParm_tips = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _qyParm_tips = [[Toast alloc] init];
    });
    
    _qyParm_tips.y = y;
    if (_qyParm_tips.superview != nil && _qyParm_tips.superview != view) {
        if (![string isEqualToString:_qyParm_tips.qyParm_tipsLabel.text]) {
            _qyParm_tips.qyParm_durationTime = qyParm_durationTime;
            _qyParm_tips.qyParm_canClick = enableClick;
            
            _qyParm_tips.qyParm_tipsLabel.text = string;
            
        }
    } else if (_qyParm_tips.superview == nil) {
        if (qyParm_durationTime > 0) {
            [_qyParm_tips createTime];
        }
    } else if (_qyParm_tips.superview == view) {
        if (qyParm_durationTime > 0) {
            [_qyParm_tips createTime];
        }
    }
    
    [_qyParm_tips showView];
    return _qyParm_tips;
}


- (instancetype)init {
    if (self = [super init]) {
        
        [self ml_setView];
        
    }
    return self;
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    
    _qyParm_tipsTitle = @"O(∩_∩)O哈哈哈~";
    _qyParm_tipsFont = kGlobelMediumFont(12);
    _qyParm_tipsColor = kTitleColor222;
    _bottomViewColor = kWhiteColor;
    _qyParm_canClick = YES;
}


- (void)ml_setView {
    
    self.alpha = 0;
    
    UIView *view = [[UIView alloc] init];
    
    
    view.backgroundColor = _bottomViewColor;
    view.layer.shadowColor = [UIColor colorWithRed:20/255.0 green:35/255.0 blue:55/255.0 alpha:0.1].CGColor;
    view.layer.shadowOffset = CGSizeMake(0,6);
    view.layer.shadowOpacity = 1;
    view.layer.shadowRadius = 14;
    view.layer.cornerRadius =  kScaleWidth(12);
    view.layer.borderWidth =  1;
    view.layer.borderColor =  kLineColor.CGColor;

    [self addSubview:view];
    self.qyParm_tipsBottomView = view;
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.numberOfLines = 0;
    qyParm_tipsLabel.font = _qyParm_tipsFont;
    qyParm_tipsLabel.textColor = _qyParm_tipsColor;
    qyParm_tipsLabel.textAlignment = NSTextAlignmentCenter;
    [view addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;

}

- (void)setQyParm_tipsTitle:(NSString *)qyParm_tipsTitle {
    _qyParm_tipsTitle = qyParm_tipsTitle;
    self.qyParm_tipsLabel.text = qyParm_tipsTitle;
    [self layoutSubviews];
}

- (void)setQyParm_tipsFont:(UIFont *)qyParm_tipsFont {
    _qyParm_tipsFont = qyParm_tipsFont;
    self.qyParm_tipsLabel.font = qyParm_tipsFont;
}

- (void)setQyParm_tipsColor:(UIColor *)qyParm_tipsColor {
    _qyParm_tipsColor = qyParm_tipsColor;
    self.qyParm_tipsColor = qyParm_tipsColor;
}


- (void)setBottomViewColor:(UIColor *)bottomViewColor {
    _bottomViewColor = bottomViewColor;
    self.qyParm_tipsBottomView.backgroundColor = bottomViewColor;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat maxW = kWidth - kScaleWidth(60);
    CGSize tipsLabelSize = [_qyParm_tipsTitle qyFunc_sizeWithFont:_qyParm_tipsFont maxW:maxW];
    
    CGFloat tipsLabelX = kScaleWidth(21);
    CGFloat tipsLabelY = kScaleWidth(10);
    CGFloat tipsLabelW = tipsLabelSize.width;
    CGFloat tipsLabelH = tipsLabelSize.height;
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
    
    
    
    CGFloat tipsBottomViewW = CGRectGetMaxX(self.qyParm_tipsLabel.frame) + kScaleWidth(21);
    CGFloat tipsBottomViewH = CGRectGetMaxY(self.qyParm_tipsLabel.frame) + kScaleWidth(10);
    self.qyParm_tipsBottomView.frame = CGRectMake(0, 0, tipsBottomViewW, tipsBottomViewH);
    self.qyParm_tipsBottomView.centerX = kWidth * 0.5;
    
    UIViewController *vc = [self View:self.superview];
    
    
    if (self.y > 0) {
        if (self.superview == nil) {
            self.qyParm_tipsBottomView.centerY = self.y;
        } else if (self.superview != nil && vc == nil) {
            self.qyParm_tipsBottomView.centerY = self.y;
        } else if (vc != nil) {
            if (vc.navigationController.navigationBar.isHidden) {
                self.qyParm_tipsBottomView.centerY = self.y;
            } else  {
                self.qyParm_tipsBottomView.centerY = self.y;
            }
        }
    } else {
        CGFloat y =  kHeight-kScaleWidth(100);
        
        if ([self isKeyboardVisible]) {
            CGRect keyboardFrame = [self currentKeyboardFrame];
            y -= keyboardFrame.size.height;
        }

        y -= kSafeAreaBottomHeight;
        
        if (self.superview == nil) {
            self.qyParm_tipsBottomView.centerY = y;
        } else if (self.superview != nil && vc == nil) {
            self.qyParm_tipsBottomView.centerY = y;
        } else if (vc != nil) {
            if (vc.navigationController.navigationBar.isHidden) {
                self.qyParm_tipsBottomView.centerY = y;
            } else  {
                self.qyParm_tipsBottomView.centerY = y;
            }
        }
    }
    
    
    
    
    
}

- (UIViewController *)View:(UIView *)view{
    UIResponder *responder = view;
    while ((responder = [responder nextResponder])) {
        if ([responder isKindOfClass:[UIViewController class]]) {
            return (UIViewController *)responder;
        }
    }
    return nil;
}

- (void)showView {
    
    if (self.superview == nil) {
        [UIView animateWithDuration:0.3 animations:^{
            self.alpha = 1;
        } completion:^(BOOL finished) {
            
        }];
    }
    
    if (_qyParm_durationTime <= 0) {
        
        return ;
    }
    
    [self createTime];
    
}

- (void)createTime {
    
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    self.timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
    uint64_t interval = (uint64_t)(0.1* NSEC_PER_SEC);
    dispatch_source_set_timer(self.timer, start, interval, 0.0 * NSEC_PER_SEC);
    dispatch_source_set_event_handler(self.timer, ^{
        
        self.qyParm_durationTime -= 0.1;
        dispatch_async(dispatch_get_main_queue(), ^{
            
            if (self.qyParm_durationTime <= 0) {
                dispatch_cancel(self.timer);
                [UIView animateWithDuration:0.3 animations:^{
                    self.alpha = 0;
                } completion:^(BOOL finished) {
                    [self removeFromSuperview];
                }];
            }
        });
    });
    dispatch_resume(self.timer);
}



+ (void)qyParm_hideTips {
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [Toast qyFunc_hideTipsFromeView:app.window];
}

+ (void)qyFunc_hideTipsFromeView:(UIView *)view {
    
    for (UIView *subView in view.subviews) {
        if ([subView isKindOfClass:[Toast class]]) {
            [UIView animateWithDuration:0.3 animations:^{
                subView.alpha = 0;
            } completion:^(BOOL finished) {
                [subView removeFromSuperview];
            }];
        }
    }
}

- (void)show {
    [[UIApplication sharedApplication].keyWindow addSubview:self];
}


+ (void)showTipsViewWithString:(NSString *)string enableClick:(BOOL)enableClick {
    
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [Toast showTipsViewWithString:string qyParm_durationTime:3 withView:app.window enableClick:enableClick y:0];
}

+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime enableClick:(BOOL)enableClick {
    
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [Toast showTipsViewWithString:string qyParm_durationTime:qyParm_durationTime withView:app.window enableClick:enableClick y:0] ;
}
+ (void)showTipsViewWithString:(NSString *)string withView:(UIView *)view enableClick:(BOOL)enableClick {
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [Toast showTipsViewWithString:string qyParm_durationTime:3 withView:app.window enableClick:enableClick y:0];
}


+ (void)showTipsViewWithString:(NSString *)string {
    
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [Toast showTipsViewWithString:string qyParm_durationTime:3 withView:app.window enableClick:YES y:kHeight/2];
}

//+ (void)showTipsViewWithString:(NSString *)string y:(CGFloat)y {
//    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
//    [Toast showTipsViewWithString:string qyParm_durationTime:3 withView:app.window enableClick:YES y:kHeight/2];
//}

+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime {
    
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [Toast showTipsViewWithString:string qyParm_durationTime:qyParm_durationTime withView:app.window enableClick:YES y:0];
}


+ (void)showTipsViewWithString:(NSString *)string withView:(UIView *)view {
    [Toast showTipsViewWithString:string qyParm_durationTime:3 withView:view enableClick:YES y:0];
}

+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime withView:(UIView *)view enableClick:(BOOL)enableClick y:(CGFloat)y{
    
    if (string.length == 0) {
        return;
    }
    
    if ([LEEAlert getAlertWindow].hidden==false && [LEEAlert getAlertWindow].windowLevel == UIWindowLevelAlert) {
        view = [LEEAlert getAlertWindow];
    }
    
    Toast *qyParm_tips = [Toast tipsViewWithString:string qyParm_durationTime:(CGFloat)qyParm_durationTime withView:(UIView *)view enableClick:(BOOL)enableClick y:y];
    qyParm_tips.qyParm_durationTime = qyParm_durationTime;
    if (!enableClick) {
        qyParm_tips.frame = CGRectMake(0, 0, kWidth, kHeight);
    }else {
        qyParm_tips.frame = CGRectZero;
    }
    qyParm_tips.qyParm_tipsTitle = string;
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [view addSubview:qyParm_tips];
    });

}



- (BOOL)isKeyboardVisible {
    UIView *keyboardView = [self keyboardView];
    UIWindow *keyboardWindow = keyboardView.window;
    if (!keyboardView || !keyboardWindow) {
        return NO;
    }
    CGRect rect = CGRectIntersection(CGRectFlatted(keyboardWindow.bounds), CGRectFlatted(keyboardView.frame));
    if (CGRectIsValidated(rect) && !CGRectIsEmpty(rect)) {
        return YES;
    }
    return NO;
}

- (UIView *)keyboardView {
    for (UIWindow *window in UIApplication.sharedApplication.windows) {
        UIView *view = [self getKeyboardViewFromWindow:window];
        if (view) {
            return view;
        }
    }
    return nil;
}

- (UIView *)getKeyboardViewFromWindow:(UIWindow *)window {
    
    if (!window) return nil;
    
    NSString *windowName = NSStringFromClass(window.class);
    if (![windowName isEqualToString:kHMD("UIRemoteKeyboardWindow")]) {

        return nil;
    }
    
    for (UIView *view in window.subviews) {
        NSString *viewName = NSStringFromClass(view.class);
        if (![viewName isEqualToString:kHMD("UIInputSetContainerView")]) {

            continue;
        }
        for (UIView *subView in view.subviews) {
            NSString *subViewName = NSStringFromClass(subView.class);
            if (![subViewName isEqualToString:kHMD("UIInputSetHostView")]) {

                continue;
            }
            return subView;
        }
    }
    
    return nil;
}

- (CGRect)currentKeyboardFrame {
    UIView *keyboardView = [self keyboardView];
    if (!keyboardView) {
        return CGRectNull;
    }
    UIWindow *keyboardWindow = keyboardView.window;
    if (keyboardWindow) {
        return [keyboardWindow convertRect:CGRectFlatted(keyboardView.frame) toWindow:nil];
    } else {
        return CGRectFlatted(keyboardView.frame);
    }
}



@end
