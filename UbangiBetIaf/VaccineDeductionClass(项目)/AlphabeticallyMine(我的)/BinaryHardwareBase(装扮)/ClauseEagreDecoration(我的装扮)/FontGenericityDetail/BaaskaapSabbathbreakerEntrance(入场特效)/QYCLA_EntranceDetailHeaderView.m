
#import "QYCLA_EntranceDetailHeaderView.h"
#import <SVGA.h>

@interface QYCLA_EntranceDetailHeaderView ()
@property (nonatomic, weak) UIImageView *qyParm_img;

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;


@end

@implementation QYCLA_EntranceDetailHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    [self qyFunc_setTitle:@"入场特效"];
    
    UIImageView *qyParm_decorationImageView = [[UIImageView alloc] init];
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_img = qyParm_decorationImageView;
}




- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    [super qyFunc_setViewDataWithModel:model];

    
    kWeakObj(self);
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        kStrongObj(self);
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
            

            NSMutableAttributedString *qyParm_nikeName = [[NSMutableAttributedString alloc] init];
            [qyParm_nikeName yy_appendString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname];
            qyParm_nikeName.yy_font = kGlobelMediumFont(24);
            qyParm_nikeName.yy_color = kColor(0xffffff);
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self.player setAttributedText:qyParm_nikeName forKey:kHMD("psd_45")];

            });
        }
    } failureBlock:^(NSError * _Nullable error) {
        
    }];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_img.frame = self.containerView.bounds;
}


- (SVGAPlayer *)player {
    
    if (!_player) {
        CGFloat h = kScaleWidth(80);
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(0, (self.height - h) * 0.3, self.width, h)];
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
