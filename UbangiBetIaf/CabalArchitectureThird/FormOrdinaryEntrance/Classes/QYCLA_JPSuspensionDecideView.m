
#import "QYCLA_JPSuspensionDecideView.h"
#import "QYCLA_JPSuspensionEntrance.h"

@interface QYCLA_JPSuspensionDecideView ()
@property (nonatomic, weak) UIVisualEffectView *qyParm_effectView;
@property (nonatomic, weak) CALayer *qyParm_deleteBgLayer;
@property (nonatomic, weak) UIImageView *qyParm_iconView;
@property (nonatomic, weak) UILabel *titleLabel;
@end

@implementation QYCLA_JPSuspensionDecideView
{
    CGFloat _radius;
    CGFloat _diagonalLength;
    CGPoint _showCenter;
}

+ (instancetype)suspensionDecideView {
    return [[self alloc] init];
}

- (instancetype)init {
    if (self = [super init]) {
        self.userInteractionEnabled = NO;
        
        CGFloat scale = [UIScreen mainScreen].bounds.size.width / 375.0;
        _radius = 160.0 * scale;
        _diagonalLength = sqrt(pow(_radius, 2) * 0.5);
    
        UIVisualEffectView *qyParm_effectView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleDark]];
        qyParm_effectView.layer.cornerRadius = _radius;
        qyParm_effectView.layer.masksToBounds = YES;
        [self addSubview:qyParm_effectView];
        self.qyParm_effectView = qyParm_effectView;
        
        CALayer *qyParm_deleteBgLayer = [CALayer layer];
        qyParm_deleteBgLayer.backgroundColor = [UIColor colorWithRed:232.0 / 255.0 green:81.0 / 255.0 blue:83.0 / 255.0 alpha:1.0].CGColor;
        qyParm_deleteBgLayer.cornerRadius = _radius;
        qyParm_deleteBgLayer.masksToBounds = YES;
        [self.layer addSublayer:qyParm_deleteBgLayer];
        self.qyParm_deleteBgLayer = qyParm_deleteBgLayer;
        
        UIImageView *qyParm_iconView = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, 40, 40)];
        [self addSubview:qyParm_iconView];
        self.qyParm_iconView = qyParm_iconView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.font = [UIFont systemFontOfSize:12];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.textColor = [UIColor lightGrayColor];
        titleLabel.text = @"取消浮窗";
        [titleLabel sizeToFit];
        [self addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        self.qyParm_isDecideDelete = NO;
    }
    return self;
}

- (void)didMoveToSuperview {
    [super didMoveToSuperview];
    
    _showCenter = CGPointMake(self.superview.bounds.size.width, self.superview.bounds.size.height);
    
    CGFloat wh = _radius * 2;
    self.frame = CGRectMake(0, 0, wh, wh);
    self.center = CGPointMake(_showCenter.x + _diagonalLength, _showCenter.y + _diagonalLength);
    
    self.qyParm_effectView.frame = self.bounds;
    self.qyParm_deleteBgLayer.frame = self.bounds;
    
    CGFloat scale = [UIScreen mainScreen].bounds.size.width / 375.0;
    self.qyParm_iconView.frame = CGRectMake(78.0 * scale, 60 * scale, self.qyParm_iconView.frame.size.width, self.qyParm_iconView.frame.size.height);
    
    self.titleLabel.center = CGPointMake(CGRectGetMidX(self.qyParm_iconView.frame), CGRectGetMaxY(self.qyParm_iconView.frame) + 10 + self.titleLabel.frame.size.height * 0.5);
}

- (void)show {
    if (_qyParm_isShowing) return;
    _showPersent = 1.0;
    _qyParm_isShowing = YES;
    _qyParm_isTouch = NO;
    [UIView animateWithDuration:0.25 animations:^{
        self.center = self->_showCenter;
    }];
}

- (void)hideWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView {
    if (_showPersent == 0) return;
    _showPersent = 0.0;
    _qyParm_isShowing = NO;
    
    BOOL isDelete = qyParm_suspensionView != nil;
    if (isDelete) {
        qyParm_suspensionView.frame = qyParm_suspensionView.superview ? [qyParm_suspensionView.superview convertRect:qyParm_suspensionView.frame toView:self] : [qyParm_suspensionView convertRect:qyParm_suspensionView.bounds toView:self];
        [self addSubview:qyParm_suspensionView];
    }
    
    CGFloat x = _showCenter.x + _diagonalLength;
    CGFloat y = _showCenter.y + _diagonalLength;
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_effectView.layer.transform = CATransform3DMakeScale(1, 1, 1);
        self.qyParm_deleteBgLayer.transform = CATransform3DMakeScale(1, 1, 1);
        self.qyParm_iconView.layer.transform = CATransform3DMakeScale(1, 1, 1);
        if (!self.qyParm_isDecideDelete) {
            self.qyParm_effectView.layer.backgroundColor = [UIColor clearColor].CGColor;
        }
        self.center = CGPointMake(x, y);
    } completion:^(BOOL finished) {
        self->_qyParm_isTouch = NO;
        if (isDelete) JPSEInstance.qyParm_suspensionView = nil;
    }];
}

- (void)setQyParm_isDecideDelete:(BOOL)qyParm_isDecideDelete {
    _qyParm_isDecideDelete = qyParm_isDecideDelete;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    self.qyParm_iconView.image = [UIImage imageWithContentsOfFile:qyParm_isDecideDelete ? JPSEInstance.qyParm_removeSuspensionIconPath : JPSEInstance.qyParm_suspensiconIconPath];
    self.titleLabel.text = qyParm_isDecideDelete ? @"取消浮窗" : @"浮窗";
    if (qyParm_isDecideDelete) {
        self.qyParm_deleteBgLayer.hidden = NO;
        self.qyParm_effectView.hidden = YES;
        self.titleLabel.textColor = [UIColor whiteColor];
    } else {
        self.qyParm_deleteBgLayer.hidden = YES;
        self.qyParm_effectView.hidden = NO;
        self.qyParm_effectView.layer.backgroundColor = [UIColor clearColor].CGColor;
        self.titleLabel.textColor = [UIColor lightGrayColor];
    }
    [CATransaction commit];
}

- (void)setShowPersent:(CGFloat)showPersent {
    if (showPersent < 0) showPersent = 0;
    if (showPersent > 1) showPersent = 1;
    if (_showPersent == showPersent) return;
    _showPersent = showPersent;
    
    self.qyParm_isShowing = showPersent == 1;
    
    CGFloat scale = 1 - showPersent;
    CGFloat x = _showCenter.x + _diagonalLength * scale;
    CGFloat y = _showCenter.y + _diagonalLength * scale;
    self.center = CGPointMake(x, y);
}

- (void)setQyParm_isShowing:(BOOL)qyParm_isShowing {
    if (_qyParm_isShowing == qyParm_isShowing) return;
    _qyParm_isShowing = qyParm_isShowing;
    if (!qyParm_isShowing) self.qyParm_isTouch = NO;
}

- (void)setQyParm_touchPoint:(CGPoint)qyParm_touchPoint {
    if (!self.qyParm_isShowing) return;
    
    CGFloat distance = sqrt(pow(_showCenter.x - qyParm_touchPoint.x, 2) + pow(_showCenter.y - qyParm_touchPoint.y, 2));
    
    if (distance > _radius) {
        self.qyParm_isTouch = NO;
    } else {
        self.qyParm_isTouch = YES;
    }
}

- (void)setQyParm_isTouch:(BOOL)qyParm_isTouch {
    if (_qyParm_isTouch == qyParm_isTouch) return;
    _qyParm_isTouch = qyParm_isTouch;
    
    CGFloat scale = qyParm_isTouch ? 1.1 : 1.0;
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_effectView.layer.transform = CATransform3DMakeScale(scale, scale, 1);
        self.qyParm_deleteBgLayer.transform = CATransform3DMakeScale(scale, scale, 1);
        self.qyParm_iconView.layer.transform = CATransform3DMakeScale(scale, scale, 1);
        if (!self.qyParm_isDecideDelete) {
            self.qyParm_effectView.layer.backgroundColor = qyParm_isTouch ? [UIColor darkGrayColor].CGColor : [UIColor clearColor].CGColor;
            self.qyParm_iconView.image = [UIImage imageWithContentsOfFile:qyParm_isTouch ? JPSEInstance.qyParm_confimSuspensionIconPath : JPSEInstance.qyParm_suspensiconIconPath];
        }
    }];
}

@end

