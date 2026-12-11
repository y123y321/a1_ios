
#import "QYCLA_WOnSeatSvgaView.h"
#import "QYCLA_SVGPas.h"


@interface QYCLA_WOnSeatSvgaView()<SVGAPlayerDelegate>

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, assign) BOOL qyParm_isAnimated;

@property (nonatomic, strong) NSMutableArray *animatedArray;

@end

@implementation QYCLA_WOnSeatSvgaView

- (void)qyFunc_addNewOnseatWithUserInfo:(QYCLA_WHPBtwOnseatInfoModel *)userInfo {
    [self.animatedArray addObject:userInfo];
    if (self.qyParm_isAnimated == YES) {
        kLog(@"---进入播放队列")
        return;
    }
    [self qyFunc_showAnimatedView];
}


- (void)qyFunc_showAnimatedView {
    
    if (self.animatedArray.count <= 0) {
        kLog(@"---没有播放礼物")
        return;
    }
    id model = self.animatedArray.firstObject;
    
    [self xzShowUserModel:model];
}


- (void)xzShowUserModel:(QYCLA_WHPBtwOnseatInfoModel *)userInfo {
    
    self.qyParm_isAnimated = YES;
    self.hidden = NO;
    self.player.hidden = NO;
    [KKPSVG parseUrl:userInfo.seat_source completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        self.player.videoItem = videoItem;
        [self.player startAnimation];
        
        NSMutableAttributedString *att1 = [[NSMutableAttributedString alloc]initWithString:kstrForMat(userInfo.user_nickname, @" 和")];
        NSMutableAttributedString *att2 = [[NSMutableAttributedString alloc]initWithString:[NSString stringWithFormat:@"%@ %@",userInfo.to_user_nickname,userInfo.text]];
        att1.yy_color = kColor(0xffffff);
        att1.yy_font = kGlobelRegularFont(22);
        att2.yy_color = kColor(0xffffff);
        att2.yy_font = kGlobelRegularFont(22);
        [self.player setAttributedText:att1 forKey:kHMD("text_01")];

        [self.player setAttributedText:att2 forKey:kHMD("text_02")];


        [self.player setImageWithURL:[NSURL URLWithString:userInfo.user_avatar] forKey:kHMD("left_img")];

        [self.player setImageWithURL:[NSURL URLWithString:userInfo.to_user_avatar] forKey:kHMD("right_img")];


        [self.animatedArray removeObject:userInfo];

    } failureBlock:^(NSError * _Nullable error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:userInfo];
    }];
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    self.qyParm_isAnimated = NO;
    self.hidden = YES;
    self.player.hidden = YES;
    [self.player stopAnimation];
    [self qyFunc_showAnimatedView];
}


- (SVGAPlayer *)player {
    if (!_player) {
        
        _player = [[SVGAPlayer alloc]initWithFrame:self.bounds];
        _player.size = CGSizeMake(kScaleWidth(375),kScaleWidth(193));
        _player.center = self.center;

        _player.delegate = self;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}

- (NSMutableArray *)animatedArray {
    if (!_animatedArray) {
        _animatedArray = [@[] mutableCopy];
    }
    return _animatedArray;
}

@end
