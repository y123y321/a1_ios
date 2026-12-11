
#import "QYCLA_SeatRippleView.h"
#import <SVGA.h>

@interface QYCLA_SeatRippleView ()<SVGAPlayerDelegate>

@property (nonatomic, strong) CAReplicatorLayer *qyParm_replicatorLayer;
@property (nonatomic, strong) NSMutableArray *qyParm_layerArray;

@property (nonatomic, strong) NSMutableArray *qyParm_playerArray;

@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, assign) BOOL qyParm_isAnimation;

@end

@implementation QYCLA_SeatRippleView

- (NSMutableArray *)qyParm_layerArray {
    
    if (!_qyParm_layerArray) {
        _qyParm_layerArray = [NSMutableArray array];
        _qyParm_playerArray = [@[] mutableCopy];
    }
    return _qyParm_layerArray;
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
}

- (void)dealloc {
    
    kLog(@"--%@销毁了", self);
    
}

- (void)qyFunc_showRipple {
 
    if (!self.qyParm_isAnimation) {
        self.qyParm_isAnimation = YES;
        SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
        if (!self.qyParm_effectsUrl.isNotBlank) {
            [qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA17] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
                self.player.hidden = NO;
            } failureBlock:^(NSError * _Nonnull error) {
                self.qyParm_isAnimation = NO;
            }];
        } else {
            [qyParm_parser parseWithURL:[NSURL URLWithString:self.qyParm_effectsUrl] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
                self.player.hidden = NO;
            } failureBlock:^(NSError * _Nullable error) {
                self.qyParm_isAnimation = NO;
            }];
        }
    }
}

- (void)qyFunc_hideRipple {
    
    NSMutableArray *temleArray = [NSMutableArray array];
    [temleArray addObjectsFromArray:self.qyParm_layerArray];
    [self.qyParm_layerArray removeAllObjects];
    for (NSInteger i = 0; i < temleArray.count; i ++) {
        CAReplicatorLayer *qyParm_replicatorLayer = (CAReplicatorLayer *)temleArray[i];
        [qyParm_replicatorLayer removeFromSuperlayer];
        qyParm_replicatorLayer = nil;
    }
}


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    self.qyParm_isAnimation = NO;
    self.player.hidden = YES;
    [self.player stopAnimation];
}


- (CABasicAnimation *)alphaAnimation{
    CABasicAnimation *alpha = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


    alpha.fromValue = @(1.0);
    alpha.toValue = @(0.0);
    return alpha;
}


- (CABasicAnimation *)scaleAnimation{
    CABasicAnimation *scale = [CABasicAnimation animationWithKeyPath:@"transform"];

    scale.fromValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 0.0, 0.0, 0.0)];
    scale.toValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 1.4, 1.4, 0.0)];
    return scale;
}

- (SVGAPlayer *)player {
    if (!_player) {
        NSInteger d = kScaleWidth(10);
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(-(d/2), -(d/2), self.width + d, self.height + d)];
        _player.delegate = self;
        _player.loops = 1.5;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}

@end
