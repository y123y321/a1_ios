
#import "QYCLA_FHHFPSIndicator.h"

#define kWidth ([[UIScreen mainScreen] bounds].size.width)
#define SIZE_fpsLabel CGSizeMake(44, 15)
#define FONT_SIZE_fpsLabel (12)
#define TAG_fpsLabel (110213)
#define TEXTCOLOR_fpsLabel ([UIColor colorWithRed:85 / 255.0 green:214 / 255.0 blue:110 / 255.0 alpha:1.00])
#define PADDING_TOP_fpsLabel (15)

#if TARGET_IPHONE_SIMULATOR 
#define PADDING_LEFT_fpsLabel (47)
#define PADDING_RIGHT_fpsLabel (9)
#define PADDING_CENTER_fpsLabel (1)
#elif TARGET_OS_IPHONE  
#define PADDING_LEFT_fpsLabel (36)
#define PADDING_RIGHT_fpsLabel (-3)
#define PADDING_CENTER_fpsLabel (3)
#endif

@interface QYCLA_FHHFPSIndicator ()

{
    CADisplayLink *_qyParm_displayLink;
    NSTimeInterval _qyParm_lastTime;
    NSUInteger _count;
}

@property (nonatomic,strong)UILabel *qyParm_fpsLabel;

@end

@implementation QYCLA_FHHFPSIndicator

+ (QYCLA_FHHFPSIndicator *)sharedFPSIndicator {
    static dispatch_once_t onceToken;
    static QYCLA_FHHFPSIndicator *_instance;
    dispatch_once(&onceToken, ^{
        _instance = [[QYCLA_FHHFPSIndicator alloc] init];
    });
    return _instance;
}

- (id)init {
    if (self = [super init]) {
        _qyParm_displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(displayLinkTick:)];
        [_qyParm_displayLink setPaused:YES];
        [_qyParm_displayLink addToRunLoop:[NSRunLoop currentRunLoop] forMode:NSRunLoopCommonModes];
        
        _qyParm_fpsLabel = [[UILabel alloc] init];
        self.qyParm_fpsLabelPosition = FPSIndicatorPositionBottomCenter;
        _qyParm_fpsLabel.tag = TAG_fpsLabel;
        
        [self configFPSLabel];
        
        //添加后台挂起的时间戳，任务计时器
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
            if (![notification.object isKindOfClass:[UIApplication class]]){
                [self applicationDidBecomeActiveNotification];
            }
        }];
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillResignActiveNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
            if (![notification.object isKindOfClass:[UIApplication class]]){
                [self applicationWillResignActiveNotification];
            }
        }];
        
        
    }
    return self;
}




- (void)configFPSLabel {
    _qyParm_fpsLabel.font = [UIFont boldSystemFontOfSize:FONT_SIZE_fpsLabel];
    _qyParm_fpsLabel.backgroundColor = [UIColor clearColor];
    _qyParm_fpsLabel.textColor = TEXTCOLOR_fpsLabel;
    _qyParm_fpsLabel.textAlignment = NSTextAlignmentCenter;
}

- (void)displayLinkTick:(CADisplayLink *)qyParm_link {
    if (_qyParm_lastTime == 0) {
        _qyParm_lastTime = qyParm_link.timestamp;
        return;
    }
    
    _count++;
    NSTimeInterval delta = qyParm_link.timestamp - _qyParm_lastTime;
    if (delta < 1) {
        return;
    }
    _qyParm_lastTime = qyParm_link.timestamp;
    float fps = _count / delta;
    _count = 0;
    NSString *text = [NSString stringWithFormat:kHMD("%d FPS"),(int)round(fps)];

    [_qyParm_fpsLabel setText: text];
}

- (void)show {
    UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
    for (NSUInteger i = 0; i < keyWindow.subviews.count; ++i) {
        UIView *view = keyWindow.subviews[keyWindow.subviews.count - 1 - i];
        if ([view isKindOfClass:[UILabel class]] && view.tag == TAG_fpsLabel) {        
                return;
        }
    }
    [_qyParm_displayLink setPaused:NO];
    [keyWindow addSubview:_qyParm_fpsLabel];
}

- (void)hide {
    [_qyParm_displayLink setPaused:YES];
    UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
    for (UIView *label in keyWindow.subviews) {
        if ([label isKindOfClass:[UILabel class]]&& label.tag == TAG_fpsLabel) {
            [label removeFromSuperview];
            return;
        }
    }
}

- (void)applicationDidBecomeActiveNotification {
    [_qyParm_displayLink setPaused:NO];
}

- (void)applicationWillResignActiveNotification {
    [_qyParm_displayLink setPaused:YES];
}

- (void)setQyParm_fpsLabelPosition:(FPSIndicatorPosition)qyParm_fpsLabelPosition {
    _qyParm_fpsLabelPosition = qyParm_fpsLabelPosition;
    switch (_qyParm_fpsLabelPosition) {
        case FPSIndicatorPositionTopLeft:
            _qyParm_fpsLabel.frame = CGRectMake((kWidth - SIZE_fpsLabel.width) / 2 - PADDING_LEFT_fpsLabel - 1, 2.5, SIZE_fpsLabel.width, SIZE_fpsLabel.height);
            break;
        case FPSIndicatorPositionTopRight:
            _qyParm_fpsLabel.frame = CGRectMake((kWidth + SIZE_fpsLabel.width) / 2 + (PADDING_RIGHT_fpsLabel) , 2.5, SIZE_fpsLabel.width, SIZE_fpsLabel.height);
            break;
        case FPSIndicatorPositionBottomCenter:
            _qyParm_fpsLabel.frame = CGRectMake((kWidth - SIZE_fpsLabel.width) / 2 + PADDING_CENTER_fpsLabel, PADDING_TOP_fpsLabel + kStatusBarHeight, SIZE_fpsLabel.width, SIZE_fpsLabel.height);
            break;
        default:
            break;
    }
}

- (void)fpsLabelColor:(UIColor *)color {
    if (color == nil) {
        _qyParm_fpsLabel.textColor = TEXTCOLOR_fpsLabel;
    } else {
        _qyParm_fpsLabel.textColor = color;
    }    
}

@end
