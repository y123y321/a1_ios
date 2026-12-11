
typedef NS_ENUM(NSInteger, YZEStatusType) {
    YZEStatusSuccess,
    YZEStatusFailure
};

#import "QYCLA_StatusToast.h"

@interface QYCLA_StatusToast ()
@property (nonatomic, weak) UIView *qyParm_container;
@property (nonatomic, weak) UIImageView *qyParm_statusImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *messageLabel;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *message;
@property (nonatomic, assign) YZEStatusType type;
@end

@implementation QYCLA_StatusToast

+ (instancetype)qyFunc_showSuccessWithTitle:(NSString *)title message:(NSString *)message {
    return [self qyFunc_showToastWithTitle:title message:message type:YZEStatusSuccess];
}

+ (instancetype)qyFunc_showFailureWithTitle:(NSString *)title message:(NSString *)message {
    return [self qyFunc_showToastWithTitle:title message:message type:YZEStatusFailure];
}

+ (instancetype)qyFunc_showToastWithTitle:(NSString *)title message:(NSString *)message type:(YZEStatusType)type {
    
    CGFloat toastX = 0;
    CGFloat toastY = 0;
    CGFloat toastW = kWidth;
    CGFloat toastH = kHeight;
    CGRect toastF = CGRectMake(toastX, toastY, toastW, toastH);
    
    QYCLA_StatusToast *toast = [[QYCLA_StatusToast alloc] initWithFrame:toastF title:title message:message type:type];
    return toast;
}


- (instancetype)initWithFrame:(CGRect)frame title:(NSString *)title message:(NSString *)message type:(YZEStatusType)type {
    
    if (self = [super initWithFrame:frame]) {
        
        self.titleFont = kGlobelMediumFont(14);
        self.titleColor = kTitleColor222;
        
        self.messageFont = kGlobelRegularFont(10);
        self.messageColor = kTitleColor222;
        
        self.title = title;
        self.message = message;
        self.type = type;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setData];
    }
    
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *qyParm_container = [[UIView alloc] init];
    qyParm_container.backgroundColor = kColor(0xffffff);
    [self addSubview:qyParm_container];
    self.qyParm_container = qyParm_container;
    
    UIImageView *qyParm_statusImageView = [[UIImageView alloc] init];
    [qyParm_container addSubview:qyParm_statusImageView];
    self.qyParm_statusImageView = qyParm_statusImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = self.titleColor;
    titleLabel.font = self.titleFont;
    [qyParm_container addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *messageLabel = [[UILabel alloc] init];
    messageLabel.numberOfLines = 0;
    messageLabel.textAlignment = NSTextAlignmentCenter;
    messageLabel.textColor = self.messageColor;
    messageLabel.font = self.messageFont;
    [qyParm_container addSubview:messageLabel];
    self.messageLabel = messageLabel;
    
}

- (void)qyFunc_setData {
    
    
    self.titleLabel.text = self.title;
    
    self.messageLabel.text = self.message;
    
    if (self.type == YZEStatusSuccess) {
        
        self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("toast_success")];

        
    } else if (self.type == YZEStatusFailure) {
        
        
        
    } else {
       
        self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("toast_success")];

        
    }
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


- (void)qyFunc_showView {

    [self qyFunc_frame];
    
    [self performSelector:@selector(qyFunc_hideView) withObject:nil afterDelay:2.5f];
    
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_container.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x0000000, 0.3);
        self.qyParm_container.alpha = 1;
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_container.alpha = 0;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)dealloc {
    
    kLog(@"---销毁了");
    
}

- (void)qyFunc_frame {
    
    
    CGFloat containerW = kScaleWidth(270);
    CGFloat containerX = (kWidth - containerW) * 0.5;
    
    
    
    CGFloat statusImageViewW = kScaleWidth(33);
    
    CGSize qyParm_titleSize = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font];
    CGFloat titleLabelW = qyParm_titleSize.width;
    
    CGFloat margin = kScaleWidth(6);
    
    CGFloat statusImageViewX = (containerW - (statusImageViewW + titleLabelW + margin)) * 0.5;
    CGFloat statusImageViewY = kScaleWidth(38);
    CGFloat statusImageViewH = kScaleWidth(29);
    self.qyParm_statusImageView.frame = CGRectMake(statusImageViewX, statusImageViewY, statusImageViewW, statusImageViewH);
    
    
    CGFloat titleLabelH = qyParm_titleSize.height;
    CGFloat titleLabelX = self.qyParm_statusImageView.right + margin;
    CGFloat titleLabelY = self.qyParm_statusImageView.bottom - titleLabelH - kScaleWidth(4);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);

    
    CGFloat messageLabelX = kScaleWidth(20);
    CGFloat messageLabelW = containerW - messageLabelX * 2;
    
    CGSize messageSize = [self.messageLabel.text qyFunc_sizeWithFont:self.messageLabel.font maxW:messageLabelW];
    CGFloat messageLabelY = self.qyParm_statusImageView.bottom + kScaleWidth(23);
    CGFloat messageLabelH = messageSize.height;
    self.messageLabel.frame = CGRectMake(messageLabelX, messageLabelY, messageLabelW, messageLabelH);
    
    
    
    CGFloat containerH = self.messageLabel.bottom +kScaleWidth(40);
    CGFloat containerY = (kHeight - containerH) * 0.5;
    self.qyParm_container.frame = CGRectMake(containerX, containerY, containerW, containerH);
    [self.qyParm_container qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
}

@end
