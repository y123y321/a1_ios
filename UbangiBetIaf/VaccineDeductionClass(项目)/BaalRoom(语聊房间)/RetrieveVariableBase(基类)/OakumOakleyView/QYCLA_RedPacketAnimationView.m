
#import "QYCLA_RedPacketAnimationView.h"
#import <SVGAParser.h>
#import <SVGAPlayer.h>
#import "QYCLA_RedPacketRewardView.h"
@interface YZERedPacketClickView : UIView

@property (nonatomic, weak) UIImageView *qyParm_shiningImageView;
@property (nonatomic, weak) UIImageView *qyParm_redPacketImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@end

@implementation YZERedPacketClickView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UIImageView *qyParm_shiningImageView = [[UIImageView alloc] init];
    qyParm_shiningImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_click_shining")];

    [self addSubview:qyParm_shiningImageView];
    self.qyParm_shiningImageView = qyParm_shiningImageView;
    
    NSInteger r = arc4random_uniform(4) + 1;
    
    UIImageView *qyParm_redPacketImageView = [[UIImageView alloc] init];
    qyParm_redPacketImageView.contentMode = UIViewContentModeCenter;
    qyParm_redPacketImageView.image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("red_packet_open_%ld"), r]];

    [self addSubview:qyParm_redPacketImageView];
    self.qyParm_redPacketImageView = qyParm_redPacketImageView;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.backgroundColor = kRGBColor(0x000000, 0.66);
    qyParm_timeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLabel.textColor = kColor(0xffffff);
    qyParm_timeLabel.font = kGlobelRegularFont(10);
    [self addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    [self qyFunc_startAnimation];
}

- (void)qyFunc_startAnimation {
    
    
    CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

          
   rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];

   rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];

   rotateAnimation.duration = 3;

   rotateAnimation.removedOnCompletion = NO;
   
   rotateAnimation.fillMode = kCAFillModeForwards;
   
   rotateAnimation.repeatCount = MAXFLOAT;

   [self.qyParm_shiningImageView.layer addAnimation:rotateAnimation forKey:@""];




    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    

    self.qyParm_shiningImageView.frame = self.bounds;
    
    self.qyParm_redPacketImageView.frame = self.bounds;
    
    CGFloat timeLabelW = kScaleWidth(72);
    CGFloat timeLabelH = kScaleWidth(15);
    CGFloat timeLabelX = (self.width - timeLabelW) * 0.5;
    CGFloat timeLabelY = self.height - timeLabelH - kScaleWidth(11);
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    [self.qyParm_timeLabel qyFunc_cornerAllCornersWithCornerRadius:timeLabelH * 0.5];
}

@end

@interface QYCLA_RedPacketAnimationView ()<SVGAPlayerDelegate>
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, weak) YZERedPacketClickView *qyParm_redPacketView;

@end

@implementation QYCLA_RedPacketAnimationView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
  
       
    kWeakObj(self);
    

     [self.qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA18] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        kStrongObj(self);
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
        }
    } failureBlock:^(NSError * _Nonnull error) {
        
    }];
}



- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    
    
    [player stopAnimation];
   
    
    
    CGFloat redPacketViewW = kScaleWidth(135.5);
    CGFloat redPacketViewH = kScaleWidth(135.5);
    

    int maxWidth = (int)(self.width - redPacketViewW - kScaleWidth(50));
    int maxHeight = (int)(self.height - redPacketViewH - kScaleWidth(80));
    
    CGFloat redPacketViewX = arc4random_uniform(maxWidth) + redPacketViewW * 0.5;
    CGFloat redPacketViewY = arc4random_uniform(maxHeight) + redPacketViewH * 0.5;
    CGRect redPacketViewF = CGRectMake(redPacketViewX, redPacketViewY, redPacketViewW, redPacketViewH);
    YZERedPacketClickView *qyParm_redPacketView = [[YZERedPacketClickView alloc] init];
    [qyParm_redPacketView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_clickRedPacket)]];
    qyParm_redPacketView.frame = redPacketViewF;
    [self addSubview:qyParm_redPacketView];
    self.qyParm_redPacketView = qyParm_redPacketView;
    
    qyParm_redPacketView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.3f initialSpringVelocity:15.0f options:UIViewAnimationOptionCurveEaseInOut animations:^{
        qyParm_redPacketView.transform = CGAffineTransformMakeScale(1.0, 1.0);
    } completion:^(BOOL finished) {
        
    }];
   
}

- (void)qyFunc_setEndDuration:(NSInteger)endDuration {
    
    if (endDuration <= 0) {
        [self qyFunc_hideView];
    } else {
        self.qyParm_redPacketView.qyParm_timeLabel.text = [NSString stringWithFormat:@"%lds 后消失", endDuration];
    }
}


- (void)qyFunc_clickRedPacket {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;



    parameters[kHMD("rand_reward_id")] = self.qyParm_rand_reward_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/randreward/getReward") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        YZERedPacketRewardModel *model = [YZERedPacketRewardModel qyFunc_modelWithJson:d];
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        QYCLA_RedPacketRewardView *view = [[QYCLA_RedPacketRewardView alloc] initWithFrame:vc.view.bounds qyParm_rewardModel:model];
        
        [vc.view addSubview:view];
        
        [self qyFunc_hideView];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [[responseObject valueForKey:@"c"] integerValue];




        
        if (code == 10067) {
            
            YZERedPacketRewardModel *model = [[YZERedPacketRewardModel alloc] init];
            
            model.qyParm_haveNothing = YES;
            
            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            
            QYCLA_RedPacketRewardView *view = [[QYCLA_RedPacketRewardView alloc] initWithFrame:vc.view.bounds qyParm_rewardModel:model];
            
            [vc.view addSubview:view];
            
            
        }
        
        [self qyFunc_hideView];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];

}


- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_redPacketView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:self.bounds];
        _player.delegate = self;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}

@end
