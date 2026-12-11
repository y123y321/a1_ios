
#import "QYCLA_RoomBackgroundImageview.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>

@interface QYCLA_RoomBackgroundImageview ()<SVGAPlayerDelegate>
@property (nonatomic, weak) UIView *qyParm_maskView;

@property (nonatomic, strong) SVGAParser *parse;
@property (nonatomic, strong) SVGAPlayer *player;

@end

@implementation QYCLA_RoomBackgroundImageview

- (instancetype)init {
    
    if (self = [super init]) {
        [self addSubview:self.player];
        UIView *qyParm_maskView = [[UIView alloc] init];
        qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.2);
        [self addSubview:qyParm_maskView];
        self.qyParm_maskView = qyParm_maskView;
        self.contentMode = UIViewContentModeScaleAspectFill;
        self.clipsToBounds = YES;
    }
    return self;
}
 
- (void)setSavgImageUlr:(NSString *)url{
    if (url.isNotBlank) {
        self.player.hidden = false;
        MJWeakSelf
        [self.parse parseWithURL:[NSURL URLWithString:url] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem != nil) {
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        }  failureBlock:^(NSError * _Nonnull error) {
            kLog(@"--%@", error);
        }];
    }else{
        [self.player clear];
        self.player.hidden = true;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_maskView.frame = self.bounds;
    self.player.frame = self.bounds;
}


- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}

- (SVGAPlayer *)player {
    if (!_player) {
        CGFloat playerW = kScaleWidth(60);
        CGFloat playerH = kScaleWidth(60);
        CGFloat playerX = kMargin15 + kScaleWidth(15);
        CGFloat playerY = -kMargin15;
        CGRect playerF = CGRectMake(playerX, playerY, playerW, playerH);
        
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
        _player.delegate = self;
        _player.hidden = YES;
        _player.clearsAfterStop = YES;
        _player.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _player;
}


@end
