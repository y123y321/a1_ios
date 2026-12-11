//
//  TFGifRefreshHeader.m
//  Saving
//
//  Created by Cat King on 2021/7/28.
//

#import "TFGifRefreshHeader.h"
#import <AudioToolbox/AudioToolbox.h>//轻抖动
#import <Lottie/Lottie.h>

@interface TFGifRefreshHeader ()

@property (nonatomic,strong) LOTAnimationView *loadingView;

@end

@implementation TFGifRefreshHeader

- (instancetype)init {
    if (self = [super init]) {
        self.lastUpdatedTimeLabel.hidden = YES;
        self.stateLabel.hidden = YES;
        self.mj_h = 50;
        [self addSubview:_loadingView];
    }
    return self;
}

- (void)beginRefreshing {
    if (@available(iOS 10.0, *)) {//轻抖动
        UIImpactFeedbackGenerator *impactLight = [[UIImpactFeedbackGenerator alloc]initWithStyle:UIImpactFeedbackStyleMedium];
        [impactLight impactOccurred];
    } else {
        AudioServicesPlaySystemSound(1520);
    }
    [super beginRefreshing];
}

- (void)endRefreshing {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [super endRefreshing];
    });
}

- (void)setMj_loadingViewY:(CGFloat)mj_loadingViewY{
    _mj_loadingViewY = mj_loadingViewY;
    self.loadingView.mj_y = mj_loadingViewY;
}

#pragma mark - 监听控件的刷新状态

- (void)setState:(MJRefreshState)state {
    MJRefreshCheckState;
        switch (state) {
            case MJRefreshStateIdle:{//普通闲置状态
                [self.loadingView pause];
//                self.loadingView.hidden = YES;
                break;}
            case MJRefreshStatePulling:{//松开就可以进行刷新的状态
//                self.loadingView.hidden = NO;
                break;}
            case MJRefreshStateRefreshing:{//正在刷新中的状态
                self.loadingView.animationProgress = 0;
                [self.loadingView play];
                break;}
            default:
                break;
        }
    
}
#pragma mark - 实时监听控件 scrollViewContentOffset
- (void)scrollViewContentOffsetDidChange:(NSDictionary *)change {
    [super scrollViewContentOffsetDidChange:change];
    CGPoint point;
    id newVelue = [change valueForKey:NSKeyValueChangeNewKey];
    [(NSValue *)newVelue getValue:&point];
    
    //id newVelue1 = [change objectForKey:NSKeyValueChangeNewKey];
    //CGPoint point1 = ((NSValue *)newVelue1).CGPointValue;//可以取值
    
    //id newVelue2 = [change objectForKey:@"new"];
    //CGPoint point2 = *((__bridge CGPoint *)(newVelue2));//无法取到值
    
//    self.loadingView.hidden = !(self.pullingPercent);
    CGFloat progress = point.y / ([UIScreen mainScreen].bounds.size.height);
    if(self.state != MJRefreshStateRefreshing) {
        self.loadingView.animationProgress = -progress;
    }

}

-(void)prepare{
    [super prepare];
}


#pragma mark -lazy
-(LOTAnimationView *)loadingView{
    if (_loadingView == nil) {
        _loadingView = [LOTAnimationView animationNamed:@"data"];
        _loadingView.frame = CGRectMake(([UIScreen mainScreen].bounds.size.width - 80) / 2.0, 0, 80, 55);
//        _loadingView.backgroundColor = [UIColor redColor];
        _loadingView.loopAnimation = YES;
        _loadingView.animationSpeed = 1.2;
        _loadingView.contentMode = UIViewContentModeScaleAspectFill;

    }
    return _loadingView;
}

@end
