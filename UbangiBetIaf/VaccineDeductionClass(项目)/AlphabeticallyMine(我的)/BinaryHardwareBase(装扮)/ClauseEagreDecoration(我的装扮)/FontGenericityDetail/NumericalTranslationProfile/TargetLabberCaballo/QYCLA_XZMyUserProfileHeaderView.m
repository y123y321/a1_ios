
#import "QYCLA_XZMyUserProfileHeaderView.h"
#import <SVGA.h>

@interface QYCLA_XZMyUserProfileHeaderView ()

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@end

@implementation QYCLA_XZMyUserProfileHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"我的主页特效"];
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model{
    
    if (model.ornament_id.intValue != 0 && model.ornament_id.isNotBlank) {
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
            }
        } failureBlock:^(NSError * _Nullable error) {
            
        }];
        self.player.hidden = false;
    } else {
        self.player.hidden = true;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat playerW = self.containerView.width/2;
    CGFloat playerH = self.containerView.height;
    CGFloat playerX = (self.width - playerW) * 0.5;
    CGFloat playerY = 0;
    self.player.frame = CGRectMake(playerX, playerY, playerW, playerH);
}

- (SVGAPlayer *)player {
    if (!_player) {
        _player = [[SVGAPlayer alloc]init];
        [self.containerView addSubview:_player];
    }
    return _player;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

@end
