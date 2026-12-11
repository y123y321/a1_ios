//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import "QYCLA_XHLaunchAdButton.h"
#import "QYCLA_XHLaunchAdConst.h"




#define RoundProgressColor  [UIColor whiteColor]



#define BackgroundColor [UIColor colorWithRed:0 green:0 blue:0 alpha:0.4]



#define FontColor  [UIColor whiteColor]

#define SkipTitle @"跳过"



#define DurationUnit @"S"

@interface QYCLA_XHLaunchAdButton()
@property(nonatomic,assign)SkipType qyParm_skipType;
@property(nonatomic,assign)CGFloat qyParm_leftRightSpace;
@property(nonatomic,assign)CGFloat qyParm_topBottomSpace;
@property(nonatomic,strong)UILabel *qyParm_timeLab;
@property (nonatomic,strong) CAShapeLayer *qyParm_roundLayer;
@property(nonatomic,copy)dispatch_source_t qyParm_roundTimer;
@end

@implementation QYCLA_XHLaunchAdButton

- (instancetype)initWithSkipType:(SkipType)qyParm_skipType{
    self = [super init];
    if (self) {
        
        _qyParm_skipType = qyParm_skipType;
        CGFloat y = XH_FULLSCREEN ? 44 : 20;
        self.frame = CGRectMake(XH_ScreenW-80,y, 70, 35);
        switch (qyParm_skipType) {
            case SkipTypeRoundTime:
            case SkipTypeRoundText:
            case SkipTypeRoundProgressTime:
            case SkipTypeRoundProgressText:{
                self.frame = CGRectMake(XH_ScreenW-55,y, 42, 42);
            }
                break;
            default:
                break;
        }
        
        switch (qyParm_skipType) {
            case SkipTypeNone:{
                self.hidden = YES;
            }
                break;
            case SkipTypeTime:{
                [self addSubview:self.qyParm_timeLab];
                self.qyParm_leftRightSpace = 5;
                self.qyParm_topBottomSpace = 2.5;
            }
                break;
            case SkipTypeText:{
                [self addSubview:self.qyParm_timeLab];
                self.qyParm_leftRightSpace = 5;
                self.qyParm_topBottomSpace = 2.5;
            }
                break;
            case SkipTypeTimeText:{
                [self addSubview:self.qyParm_timeLab];
                self.qyParm_leftRightSpace = 5;
                self.qyParm_topBottomSpace = 2.5;
            }
                break;
            case SkipTypeRoundTime:{
                [self addSubview:self.qyParm_timeLab];
            }
                break;
            case SkipTypeRoundText:{
                [self addSubview:self.qyParm_timeLab];
            }
                break;
            case SkipTypeRoundProgressTime:{
                [self addSubview:self.qyParm_timeLab];
                [self.qyParm_timeLab.layer addSublayer:self.qyParm_roundLayer];
            }
                break;
            case SkipTypeRoundProgressText:{
                [self addSubview:self.qyParm_timeLab];
                [self.qyParm_timeLab.layer addSublayer:self.qyParm_roundLayer];
            }
                break;
            default:
                break;
        }
    }
    return self;
}

-(UILabel *)qyParm_timeLab{
    if(_qyParm_timeLab ==  nil){
        _qyParm_timeLab = [[UILabel alloc] initWithFrame:self.bounds];
        _qyParm_timeLab.textColor = FontColor;
        _qyParm_timeLab.backgroundColor = BackgroundColor;
        _qyParm_timeLab.layer.masksToBounds = YES;
        _qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
        _qyParm_timeLab.font = [UIFont systemFontOfSize:13.5];
        [self cornerRadiusWithView:_qyParm_timeLab];
    }
    return _qyParm_timeLab;
}

-(CAShapeLayer *)qyParm_roundLayer{
    if(_qyParm_roundLayer==nil){
        _qyParm_roundLayer = [CAShapeLayer layer];
        _qyParm_roundLayer.fillColor = BackgroundColor.CGColor;
        _qyParm_roundLayer.strokeColor = RoundProgressColor.CGColor;
        _qyParm_roundLayer.lineCap = kCALineCapRound;
        _qyParm_roundLayer.lineJoin = kCALineJoinRound;
        _qyParm_roundLayer.lineWidth = 2;
        _qyParm_roundLayer.frame = self.bounds;
        _qyParm_roundLayer.path = [UIBezierPath bezierPathWithArcCenter:CGPointMake(self.qyParm_timeLab.bounds.size.width/2.0, self.qyParm_timeLab.bounds.size.width/2.0) radius:self.qyParm_timeLab.bounds.size.width/2.0-1.0 startAngle:-0.5*M_PI endAngle:1.5*M_PI clockwise:YES].CGPath;
        _qyParm_roundLayer.strokeStart = 0;
    }
    return _qyParm_roundLayer;
}

- (void)setTitleWithSkipType:(SkipType)qyParm_skipType duration:(NSInteger)duration{
    
    switch (qyParm_skipType) {
        case SkipTypeNone:{
            self.hidden = YES;
        }
            break;
        case SkipTypeTime:{
            self.hidden = NO;
            self.qyParm_timeLab.text = [NSString stringWithFormat:@"%ld %@",duration,DurationUnit];
        }
            break;
        case SkipTypeText:{
            self.hidden = NO;
            self.qyParm_timeLab.text = SkipTitle;
        }
            break;
        case SkipTypeTimeText:{
            self.hidden = NO;
            self.qyParm_timeLab.text = [NSString stringWithFormat:@"%ld %@",duration,SkipTitle];
        }
            break;
        case SkipTypeRoundTime:{
            self.hidden = NO;
            self.qyParm_timeLab.text = [NSString stringWithFormat:@"%ld %@",duration,DurationUnit];
        }
            break;
        case SkipTypeRoundText:{
            self.hidden = NO;
            self.qyParm_timeLab.text = SkipTitle;
        }
            break;
        case SkipTypeRoundProgressTime:{
            self.hidden = NO;
            self.qyParm_timeLab.text = [NSString stringWithFormat:@"%ld %@",duration,DurationUnit];
        }
            break;
        case SkipTypeRoundProgressText:{
            self.hidden = NO;
            self.qyParm_timeLab.text = SkipTitle;
        }
            break;
        default:
            break;
    }
}

-(void)startRoundDispathTimerWithDuration:(CGFloat )duration{
    NSTimeInterval period = 0.05;
    __block CGFloat roundDuration = duration;
    _qyParm_roundTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0));
    dispatch_source_set_timer(_qyParm_roundTimer, dispatch_walltime(NULL, 0), period * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(_qyParm_roundTimer, ^{
        dispatch_async(dispatch_get_main_queue(), ^{
            if(roundDuration<=0){
                self.qyParm_roundLayer.strokeStart = 1;
                DISPATCH_SOURCE_CANCEL_SAFE(self.qyParm_roundTimer);
            }
            self.qyParm_roundLayer.strokeStart += 1/(duration/period);
            roundDuration -= period;
        });
    });
    dispatch_resume(_qyParm_roundTimer);
}

-(void)setQyParm_leftRightSpace:(CGFloat)qyParm_leftRightSpace{
    _qyParm_leftRightSpace = qyParm_leftRightSpace;
    CGRect frame = self.qyParm_timeLab.frame;
    CGFloat width = frame.size.width;
    if(qyParm_leftRightSpace<=0 || qyParm_leftRightSpace*2>= width) return;
    frame = CGRectMake(qyParm_leftRightSpace, frame.origin.y, width-2*qyParm_leftRightSpace, frame.size.height);
    self.qyParm_timeLab.frame = frame;
    [self cornerRadiusWithView:self.qyParm_timeLab];
}

-(void)setQyParm_topBottomSpace:(CGFloat)qyParm_topBottomSpace{
    _qyParm_topBottomSpace = qyParm_topBottomSpace;
    CGRect frame = self.qyParm_timeLab.frame;
    CGFloat height = frame.size.height;
    if(qyParm_topBottomSpace<=0 || qyParm_topBottomSpace*2>= height) return;
    frame = CGRectMake(frame.origin.x, qyParm_topBottomSpace, frame.size.width, height-2*qyParm_topBottomSpace);
    self.qyParm_timeLab.frame = frame;
    [self cornerRadiusWithView:self.qyParm_timeLab];
}

-(void)cornerRadiusWithView:(UIView *)view{
    CGFloat min = view.frame.size.height;
    if(view.frame.size.height > view.frame.size.width) {
        min = view.frame.size.width;
    }
    view.layer.cornerRadius = min/2.0;
    view.layer.masksToBounds = YES;
}

@end
