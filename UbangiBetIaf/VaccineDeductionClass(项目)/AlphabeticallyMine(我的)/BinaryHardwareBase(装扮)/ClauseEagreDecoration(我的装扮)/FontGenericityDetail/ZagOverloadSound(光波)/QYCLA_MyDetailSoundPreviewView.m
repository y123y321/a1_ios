
#import "QYCLA_MyDetailSoundPreviewView.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>


@interface QYCLA_MyDetailSoundPreviewView ()
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@end

@implementation QYCLA_MyDetailSoundPreviewView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    [self.qyParm_operationButton setTitle:@"立即设置" forState:UIControlStateNormal];
    

}
- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model{
    [super qyFunc_previewWithModel:model];
    
    self.qyParm_decorationImageView.hidden = true;
    if (model.ornament_source != nil) {
        kWeakObj(self);
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            kStrongObj(self);
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
            }
        } failureBlock:^(NSError * _Nullable error) {
        }];
    }
}

- (void)qyFunc_operation {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_sound_wave")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        
        [self qyFunc_hideView];
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
        
    }];
    
}

- (void)layoutSubviews{
    [super layoutSubviews];
    self.player.frame = self.qyParm_decorationImageView.frame;
}

- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
        [self.containerView insertSubview:_player atIndex:0];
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
